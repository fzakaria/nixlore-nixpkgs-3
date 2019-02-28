From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rust: cannot build multi-crate packages
Date: Thu, 28 Feb 2019 21:35:47 +0000
Message-ID: <56544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56544
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It's hard to build rust packages that rely on crates within sibling directories.
This is an example:
```toml
[dependencies]
log = "0.4"
lazy_static = "1.0"
serde = "1.0"
mycrate = { version = "*", path = "../mycrate" }
```

So I tried the following:
```nix
rustPlatform.buildRustPackage rec {
  src = linkFarm "${name}-sources" [
    { name = "${name}"; path = ./.; }
    { name = "mycrate"; path = ../mycrate; }
  ];
  sourceRoot = "${src}/${name}";
}
```

and I think it would work if not for the `chmod -R +w` here:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/default.nix#L33

I don't want to just use `src = ./..;` because there are a lot of crates in the directory above this one and I don't want a change in an unrelated crate to trigger a rebuild.

EDIT:

I can do it like this, but it's not ideal:
```nix
rustPlatform.buildRustPackage rec {
  name = "crate-${version}";
  version = "0.1.0";

  src = ./.;

  cargoUpdateHook = ''
    sed -i 's|"../mycrate"|"${../mycrate}"|g' Cargo.toml
  '';
  postUnpack = "( cd zbusrpc; " + cargoUpdateHook + " )";
}
```

I don't think it'll work for deeply nested directories with crates though.

### Steps to reproduce

N/A

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.78, NixOS, 18.09.1185.9ea650bb5de (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(michael): `""`
 - channels(root): `"nixos-18.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56544
