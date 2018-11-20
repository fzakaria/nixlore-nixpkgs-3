From: "loewenheim" <loewenheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing nixos.way-cooler fails because of petgraph
Date: Tue, 20 Nov 2018 17:10:20 +0000
Message-ID: <50847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50847
X-GitHub-Login: loewenheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`way-cooler` depends on `petgraph 0.4.10`. Building the latter fails with multiple error messages like this one:
```
error[E0034]: multiple applicable items in scope
    --> src/graph_impl/stable_graph/mod.rs:1173:19
     |
1173 |         self.iter.find_map(|(i, node)| {
     |                   ^^^^^^^^ multiple `find_map` found
     |
```

`petgraph`'s [readme](https://github.com/bluss/petgraph) has this to say:
- 0.4.13
   - Fix clippy warnings by @jonasbb
   - Add docs for Csr by @ksadorf
   - Fix conflict with new stable method find_map in new Rust

The third point seems like it might be germane to this issue.

### Steps to reproduce
`nix-env -iA nixos.way-cooler`


## Technical details
```
- system: `"x86_64-linux"`
 - host os: `Linux 4.14.81, NixOS, 19.03pre159472.80738ed9dc0 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre159472.80738ed9dc0"`
 - channels(sebastian): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50847
