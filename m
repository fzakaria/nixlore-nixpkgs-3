From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Infinite recursion when cross compiling to windows
Date: Mon, 07 Jan 2019 18:07:23 +0000
Message-ID: <53587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53587
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Cross compiling any package with `pkgsCross.mingw32` or `pkgsCross.mingwW64` results in an infinite recursion error.


### Steps to reproduce

```
$ nix build nixpkgs.pkgsCross.mingw32.hello
error: infinite recursion encountered, at /nix/store/1qv5h4b5wws1xxc54zv79kyjx4g9fldn-nixos-19.03pre165037.eebd1a92637/nixos/pkgs/stdenv/generic/default.nix:148:14
(use '--show-trace' to show detailed location information)
```

The same error when just evaluating `stdenv.cc.name`
```
$ nix eval nixpkgs.pkgsCross.mingw32.stdenv.cc.name
error: infinite recursion encountered, at /nix/store/1qv5h4b5wws1xxc54zv79kyjx4g9fldn-nixos-19.03pre165037.eebd1a92637/nixos/pkgs/stdenv/generic/default.nix:148:14
(use '--show-trace' to show detailed location information)
```

I get the same results with `pkgsCross.mingwW64`

## Possible solution
A `git bisect` resulted into this commit:  a56fe056ece1d7c0b384a08467408ded507573c7
By removing the  `stdenv.cc == null` part from that commit already fixes this issue.

```diff
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index f3c4afb613e..9280da2f52e 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -96,7 +96,7 @@ rec {
                                       ++ depsHostHost ++ depsHostHostPropagated
                                       ++ buildInputs ++ propagatedBuildInputs
                                       ++ depsTargetTarget ++ depsTargetTargetPropagated) == 0;
-      dontAddHostSuffix = attrs ? outputHash && !noNonNativeDeps || stdenv.cc == null;
+      dontAddHostSuffix = attrs ? outputHash && !noNonNativeDeps;
       supportedHardeningFlags = [ "fortify" "stackprotector" "pie" "pic" "strictoverflow" "format" "relro" "bindnow" ];
       defaultHardeningFlags = if stdenv.hostPlatform.isMusl
                               then supportedHardeningFlags
```

```bash
$ nix eval -f ./. pkgsCross.mingw32.stdenv.cc.name
"i686-pc-mingw32-stage-final-gcc-debug-wrapper-7.3.0"
$ nix eval -f ./. pkgsCross.mingwW64.stdenv.cc.name
"x86_64-pc-mingw32-stage-final-gcc-debug-wrapper-7.3.0"
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.13, NixOS, 19.03.git.e33d636 (Koi)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre165037.eebd1a92637"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53587
