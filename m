From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-prefetch-url cannot be called in buildPhase
Date: Fri, 06 Jul 2018 02:03:31 +0000
Message-ID: <43093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43093
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`nix-prefetch-url` when called in `buildPhase` of `mkDerivation`, exits with the following error:
```
cannot open connection to remote store 'daemon': reading from file: Connection reset by peer
```
Either the documentation should be updated with notes on forbidding `nix-prefetch-url` calls in `nix-build`, or this is an unexpected result.

### Steps to reproduce

Not reproducible on `macos`, but on `NixOS 18.03`.
Call `nix-build` on the following `default.nix`:
```nix
with import <nixpkgs> { };
stdenv.mkDerivation {
  name = "test";
  src = ./.;
  buildInputs = [nix cacert];
  buildPhase = ''
    nix-prefetch-url https://www.google.com --name abc
  '';
  installPhase = ''
  mkdir -p $out
  '';
}
```
## Technical details

`nix-shell -p nix-info --run "nix-info -m"`:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.51, NixOS, 18.03.132768.94d80eb7247 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43093
