From: "jbboehr" <jbboehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustPackage failures with git repos
Date: Wed, 06 Jun 2018 01:04:02 +0000
Message-ID: <41518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41518
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

buildRustPackage seems to not be working properly with `Cargo.toml` that include dependencies as git repos.

For example, a `Cargo.toml` with the following dependency:
```toml
[dependencies]
bart = { git = "https://github.com/maghoff/bart" }
```

is missing this section in `.cargo/config`:

```toml
[source."https://github.com/maghoff/bart"]
git = "https://github.com/maghoff/bart"
branch = "master"
replace-with = "vendored-sources"
```


### Steps to reproduce

I've setup a repository to demonstrate a working configuration, you can switch the two sections in `default.nix` to see it fail: https://github.com/jbboehr/nix-fetch-cargo-update



## Technical details

```bash
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.43, NixOS, 18.03.132500.2f6440eb09b (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - channels(rin): `""`
 - channels(root): `"nixos-18.03.132500.2f6440eb09b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41518
