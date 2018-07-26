From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stack (haskell tool) docker fails on nixos
Date: Thu, 26 Jul 2018 11:49:28 +0000
Message-ID: <44120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44120
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Any invocation of `stack` configured with `docker` will fail on nixos.

Stack mounts himself inside the container (using docker `-v` argument). However the container may not contains the necessary dependencies, especially the dynamic linker (which are stored in `/nix/store`). Hence it fails with a "classic" `file not found` error.

### Steps to reproduce
```bash
nix-shell -p stack
# (now, in the nix-shell)
cd /tmp
stack new foo
cd foo
stack --docker --docker-image tweag/linear-types:0.1.9 --compiler ghc-8.5 build
```
This fails with:
```
Note: Enabling Nix integration, as it is required under NixOS
Received ExitFailure 1 when running
Raw command: /run/current-system/sw/bin/docker run -v /nix/store/13g0nrx8jx98fzp7nysvw3bscjgkymag-stack-1.7.1/bin/stack:/tmp/stack sha256:6c52f6d1e48298803bf79c70dd6f1fa28a3279efa3627739e7804f2d6e9d5ae7 /tmp/stack --version
```
### Workaround

The failing command can be changed slightly to get a success:
```
/run/current-system/sw/bin/docker run -v /nix/store:/nix/store -v /nix/store/13g0nrx8jx98fzp7nysvw3bscjgkymag-stack-1.7.1/bin/stack:/tmp/stack sha256:6c52f6d1e48298803bf79c70dd6f1fa28a3279efa3627739e7804f2d6e9d5ae7 /tmp/stack --version
```
(Please note the `-v /nix/store:/nix/store`)

Having this change integrated in `stack` requires a patch, I was able to get `nix-shell` with a working `stack` using this:
```nix
with import <nixpkgs> {};

let
  patchFile = writeText "stack_fix.diff"
  ''diff --git a/src/Stack/Docker.hs b/src/Stack/Docker.hs
index d6601998..8101051e 100644
--- a/src/Stack/Docker.hs
+++ b/src/Stack/Docker.hs
@@ -151,6 +151,12 @@ reexecWithOptionalContainer mprojectRoot =
                                   [ "run"
                                   , "-v"
                                   , exePath ++ ":" ++ "/tmp/stack"
+                                  -- hack for nixos
+                                  -- the copied stack executable (see previous lines)
+                                  -- is using nix `ld` which is stored inside /nix/store
+                                  -- and is not available on the docker
+                                  , "-v"
+                                  , "/nix/store:/nix/store"
                                   , iiId imageInfo
                                   , "/tmp/stack"
                                   , "--version"]
'';

  patchedStack = stack.overrideAttrs(oldAttrs: { patches = [patchFile]; });

  wrappedStack = runCommand "wrap-stack" {}
    ''
    mkdir -p $out/bin
    echo '#!/usr/bin/env bash' > $out/bin/stack
    echo '${patchedStack}/bin/stack --docker-mount /nix/store:/nix/store "$@"' >> $out/bin/stack
    chmod u+x $out/bin/stack
    '';
in

mkShell {
   buildInputs = [  wrappedStack ];
}
```
In which there is two steps:

a) Patch `stack`. This patch will be used to mount `/nix/store` in the container when `stack` setup it (i.e. this fix the first failing command line)
b) Wrap `stack` to add the `--docker-mount` option. This will be used to mount `/nix/store` in the container for any other stack command.

Note: using this nix file, then `nix-shell` and the initial example, I have a successful build.

### Workaround discussion

Unfortunately, my solution is an adhoc hack: it won't work if the container already contains a `/nix/store`. I'm open to suggestions.

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.0-rc4, NixOS, 18.09pre145679.dae9cf6106d (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09pre145679.dae9cf6106d"`
 - channels(guillaume): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44120
