From: "cyplo" <cyplo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustup stable components not available
Date: Fri, 05 Apr 2019 10:50:09 +0000
Message-ID: <59005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59005
X-GitHub-Login: cyplo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
There was a component stabilization effort in `rustup` some time ago the components with `-preview` suffix were stabilized and do not need this suffix anymore. This was a part of getting Rust 2018 edition out, making sure that the basic tools used by the community are polished.

It seems that the stable, a.k.a non-preview components are not seen by rustup on NixOS using this (nixpkgs) repo. 

Components I found where the stable version is not available: `rls`, `clippy`, `rustfmt`

Not sure if rustup itself needs updating or what the cause is tbh - but happy to help debugging if needed.

### Steps to reproduce
* install rustup from this (nixpkgs) repo (I use the tarball approach to use the repo for just some packages)

```bash
$ rustp --version
rustup 1.17.0 ( )
$ rustfmt
error: 'rustfmt' is not installed for the toolchain 'stable-x86_64-unknown-linux-gnu'
To install, run `rustup component add rustfmt`
$ rustup component add rustfmt
error: toolchain 'stable-x86_64-unknown-linux-gnu' does not contain component 'rustfmt' for target 'x86_64-unknown-linux-gnu'
```

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.109, NixOS, 18.09.2473.58efb6980fb (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(cyryl): `""`
 - channels(root): `"nixos-18.09.2473.58efb6980fb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59005
