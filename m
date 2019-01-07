From: "yvt" <yvt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go-ipfs can't get a MIME type list
Date: Mon, 07 Jan 2019 07:53:51 +0000
Message-ID: <53550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53550
X-GitHub-Login: yvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Go's standard function [`mime.TypeByExtension`](https://golang.org/pkg/mime/#TypeByExtension) uses a MIME type list loaded from standard locations to determine a MIME type from a file extension. The standard locations are [hard-coded in the standard library](https://github.com/golang/go/blob/05581fcc5c100cc2efa58355af8665cb93fed758/src/mime/type_unix.go#L19-L23). When a list is not found in these locations, it fallbacks to [a built-in database](https://github.com/golang/go/blob/05581fcc5c100cc2efa58355af8665cb93fed758/src/mime/type.go#L59-L71) which contains only a few entries.

The IPFS gateway provided by `go-ipfs` relies on this standard library function to determine the MIME type of a requested path. Without `mime.types`, it fails to determine MIME types of not-so-common file types such as XHTML.

For instance, `/ipfs/Qmf2spkd2wGYHr5k2GGQmzgBfk5HF2wAT1cxam7RkvoftH/hello.fm.xhtml` is supposed to be served with a MIME type `application/xhtml+xml`. <https://ipfs.io> (a public IPFS gateway) [does it](https://ipfs.io/ipfs/Qmf2spkd2wGYHr5k2GGQmzgBfk5HF2wAT1cxam7RkvoftH/hello.fm.xhtml) as intended:

https://user-images.githubusercontent.com/5253988/50754964-d0de3d80-129a-11e9-879a-787b6721af6e.png

`go-ipfs` installed on NixOS doesn't have `mime.types` in an expected location, so the MIME type cannot be determined and the page isn't rendered correctly:

https://user-images.githubusercontent.com/5253988/50754980-dc316900-129a-11e9-8a37-c51dfe6523cb.png

### Steps to reproduce

1) Enable `go-ipfs`:
```nix
{ ... }:
{ services.ipfs.enable = true; }
```
2) Open <http://127.0.0.1:8080/ipfs/Qmf2spkd2wGYHr5k2GGQmzgBfk5HF2wAT1cxam7RkvoftH/hello.fm.xhtml>

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.91, NixOS, 18.09.1834.9d608a6f592 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1834.9d608a6f592"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53550
