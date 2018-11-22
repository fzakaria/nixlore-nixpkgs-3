From: "jhillyerd" <jhillyerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: golint: go: cannot find GOROOT directory: /nix/store/eeeee(...)e-go-1.11/share/go
Date: Thu, 22 Nov 2018 04:54:41 +0000
Message-ID: <50907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50907
X-GitHub-Login: jhillyerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

golint fails when given a fully qualified package path.  I am able to replicate this both inside and outside of GOPATH.

Based on the error message, this more likely to be a problem with the go package than golint.

### Steps to reproduce

(be on 18.09.1381.c1427bf45ff w/ golint installed)

```bash
export GOPATH=$(mktemp -d)
cd $GOPATH
go get github.com/jhillyerd/enmime
cd src/github.com/jhillyerd/enmime/
golint $(go list)
```

Actual output:
```
go/build: importGo github.com/jhillyerd/enmime: exit status 2
go: cannot find GOROOT directory: /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-go-1.11/share/go
```

Expected output: (nothing, no lint errors presently)

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.81, NixOS, 18.09.1381.c1427bf45ff (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1381.c1427bf45ff"`
 - channels(james): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50907
