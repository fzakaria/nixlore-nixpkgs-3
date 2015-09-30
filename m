From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go: multiple package outputs(?) undocumented
Date: Wed, 30 Sep 2015 03:06:28 +0000
Message-ID: <10149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10149
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Title is my best guess. Please change it to something better once you understand what the real issue is.)

I'm trying to to set up a dev environment using `nix-shell` on `nixos-version` = `16.03pre69463.68bd8e4 (Emu)`. This is my `default.nix`:
``` nix
with import <nixpkgs> {};

goPackages.buildGoPackage rec {
  name = "yourproject";
  buildInputs = [ gdb mercurial
    goPackages.net
    goPackages.grpc
    goPackages.go-sqlite3
    goPackages.protobuf
    protobuf3_0
];
  goPackagePath = "quotedb";
  shellHook = "export GOPATH=`pwd`:$GOPATH; export PATH=`pwd`/bin:$PATH";
}
```
Having run `nix-shell` I try to run `protoc-gen-go`. I get the response that
```
The program ‘protoc-gen-go’ is currently not installed. It is provided by
several packages. You can install it by typing one of the following:
  nix-env -iA nixos.go14Packages.protobuf
  nix-env -iA nixos.go15Packages.protobuf
```
That's weird since it's clearly in the buildInputs. Examining the `$GOPATH` I see that protobuf pkgs is  under `/nix/store/4ajzfbg3mgmwgmqghhrcj5iv8g23qc6c-go1.5-protobuf-2015-08-23/`. There is no `/bin` under that path, however.

After running `nix-env -iA goPackages.protobuf` `protoc-gen-go` does become available. Apparently it is under `/nix/store/4xxf2rpwiajk5ksh9c4jhj5srp1vlqp5-go1.5-protobuf-2015-08-23-bin/`.
1. Is this behavior documented somewhere? Why is there this split? I couldn't find it in the Nixpkgs Contributors Guide and didn't see when skimming `pkgs/top-level/go-packages.nix` either.
2. How DO I get the `protoc-gen-go` binary into my path? `goPackages.protobuf` ∈ `buildInputs` doesn't seem to be the way.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10149
