From: "pierrebeaucamp" <pierrebeaucamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't build Go binaries with CGO disabled
Date: Tue, 12 Dec 2017 22:29:06 +0000
Message-ID: <32617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32617
X-GitHub-Login: pierrebeaucamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm building a fairly large Go project using `buildGoPackage` and generated dependencies using `go2nix`. The projects builds fine. However, in an effort to build static Go binaries instead of dynamically linked ones, I disabled CGO by adding  `CGO_ENABLED=0;` to my nix expression. This breaks the build: It fails with:
```
go install net: open /nix/store/g7di6q71fzz48sryfp0y2k7il2lazi2b-go-1.9.2/share/go/pkg/linux_amd64/net.a: permission denied
```
### Steps to reproduce
Build a Go package with the following `default.nix`:
```
{ pkgs ? import <nixpkgs> {}}:

pkgs.buildGoPackage rec {
  name = "myGoPackage-${version}";
  version = "1.0.0";
  src = ./.;

  CGO_ENABLED=0;

  goPackagePath = "github.com/pierrebeaucamp/myGoPackage";
  goDeps = ./deps.nix;
}
```
## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.66, NixOS, 18.03pre121925.3eccd0b11d1 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre121925.3eccd0b11d1"`
 - channels(pierrebeaucamp): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

```
This is most likely caused by using `go install` in `buildGoPackage`. `go install` is known to cause problems when used in combination with `CGO_ENABLED=0`, see https://github.com/golang/go/issues/18981
I don't know why `go install` was chosen over `go build`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32617
