From: "emberian" <emberian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openssl package doesn't install pkg-config files
Date: Wed, 23 Jan 2019 00:59:08 +0000
Message-ID: <54489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54489
X-GitHub-Login: emberian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The openssl package does not install the pkg-config configuration. This means that, for example, the opam `conf-openssl` package cannot figure out how to use a nix-installed `openssl`.

I notice that `/nix/store/ili5fbi77c2n0qy7px7kz02fbcmvpy71-openssl-1.1.1a-dev/` has the `.pc` files I need but I do not know how to put those in a place where opam can reliably use them.

### Steps to reproduce

1. `nix-env -i openssl`
2. Observe absence of `~/.nix-profile/lib/pkgconfig/openssl.pc` (or `libssl.pc` or `libcrypto.pc`)

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.0-041800rc6-generic, Ubuntu, 18.10 (Cosmic Cuttlefish)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(cmr): `"nixpkgs-19.03pre167188.4b6020faf58"`
 - nixpkgs: `/home/cmr/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54489
