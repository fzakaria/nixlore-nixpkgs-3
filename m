From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using `buildOcaml` in `nix-shell` results in error about mkdir
Date: Fri, 07 Dec 2018 13:15:31 +0000
Message-ID: <51658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51658
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I tried using `buildOcaml` from `ocaml-ng.ocamlPackages_4_07` and when running `nix-shell` it gave me an error about:

```
mkdir: cannot create directory '/nix/store/7mmv0hk8r13vlm8vp88qzl0dkwpppzm8-ocaml-OCaml-Demo-0.0.1': Read-only file system
```

### Steps to reproduce

```
pkgs.ocaml-ng.ocamlPackages_4_07.buildOcaml {
  name = "OCaml-Demo";
  version = "0.0.1";
  src = null;
}
```

It appears due to the way `ocamlPackages.findlib` is trying to create some find lib destination directory when `createFindlibDestdir = true;`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51658
