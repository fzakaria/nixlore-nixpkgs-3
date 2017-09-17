From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivial-builders: use shellcheck instead of 'sh -n'
Date: Sun, 17 Sep 2017 22:55:37 +0000
Message-ID: <28001.c330099870@nixpkgs.nixlore.dev>
In-Reply-To: <28001@nixpkgs.nixlore.dev>
References: <28001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28001#issuecomment-330099870
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there :)
Regardless of using `shellcheck` or `${stdenv.shell} -n`, the current `checkPhase` of `writeShellScriptBin` works on `$out` but should work on `$out/bin/$name` to take `destination = "/bin/${name}"` into account.

The `bug.nix` below can be used to reproduce the problem:
```
{ pkgs ? import <nixpkgs> {} }:
let inherit (pkgs) stdenv;
    builders = pkgs.callPackage pkgs/build-support/trivial-builders.nix {};
in stdenv.mkDerivation rec {
  name             = "bug";
  preferLocalBuild = true;
  script           = builders.writeShellScriptBin "error.sh" ''echo ERROR;)'';
  builder          = pkgs.writeText "builder.sh" ''echo ${script}/bin/error.sh >$out'';
}
```
Then in `nixpkgs`' root:
```
nixpkgs % nix-build --no-out-link bug.nix
these derivations will be built:
  /nix/store/y170bj8w6dgcqd6cn25x90q6a0mxxc3f-error.sh.drv
  /nix/store/y106m8b46hdyw61yhn6plfvpwbx3abg6-builder.sh.drv
  /nix/store/pd9s4qimc91l8mmnl3w1pp93qnnhfm2l-bug.drv
these paths will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/vy068lswf10rhx4spys7zmpy2fp6i3m0-stdenv
building path(s) ‘/nix/store/rn0609ifd0ar930l6bax21x1kcagga45-error.sh’
/nix/store/rn0609ifd0ar930l6bax21x1kcagga45-error.sh: /nix/store/rn0609ifd0ar930l6bax21x1kcagga45-error.sh: Is a directory
builder for ‘/nix/store/y170bj8w6dgcqd6cn25x90q6a0mxxc3f-error.sh.drv’ failed with exit code 126
cannot build derivation ‘/nix/store/pd9s4qimc91l8mmnl3w1pp93qnnhfm2l-bug.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/pd9s4qimc91l8mmnl3w1pp93qnnhfm2l-bug.drv’ failed
```
This patch can fix it:
```
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -68,7 +68,7 @@ rec {
         ${text}
         '';
       checkPhase = ''
-        ${stdenv.shell} -n $out
+        ${stdenv.shell} -n $out/bin/$name
       '';
     };

```
The syntax error is detected:
```
nixpkgs 100% nix-build --no-out-link bug.nix
these derivations will be built:
  /nix/store/122rdnb5470c1jj9bdh44hzbn8nm1d1j-error.sh.drv
  /nix/store/wds5dcqqmfyj95b9dh7bhd74iz01icm7-builder.sh.drv
  /nix/store/1dmp6zi5dp6fncnmbvsq3yy0nll6kf30-bug.drv
these paths will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/vy068lswf10rhx4spys7zmpy2fp6i3m0-stdenv
building path(s) ‘/nix/store/wbladhn0dgq9n0fhvk6s5dncgr9a26ic-error.sh’
/nix/store/wbladhn0dgq9n0fhvk6s5dncgr9a26ic-error.sh/bin/error.sh: line 2: syntax error near unexpected token `)'
/nix/store/wbladhn0dgq9n0fhvk6s5dncgr9a26ic-error.sh/bin/error.sh: line 2: `echo ERROR;)'
builder for ‘/nix/store/122rdnb5470c1jj9bdh44hzbn8nm1d1j-error.sh.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/1dmp6zi5dp6fncnmbvsq3yy0nll6kf30-bug.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/1dmp6zi5dp6fncnmbvsq3yy0nll6kf30-bug.drv’ failed
```
Regards.
