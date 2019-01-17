From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rust 1.31.0 shared libs are bundled with jemalloc
Date: Thu, 17 Jan 2019 15:15:46 +0000
Message-ID: <54183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54183
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If produced shared library depends on rust libstd loading fails with:
```
/nix/store/iirmdj1va9jhgc0j5jhz90sq7j8jf0qy-rustc-1.31.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/libstd-425a190362e7ac74.so: cannot allocate memory in static TLS block
```
I suspect this issue is produce by commit:
https://github.com/NixOS/nixpkgs/pull/49557/commits/4b0d441cc4db398222efc17973386ea0fe897a41 - which defaults building rust with jemalloc, there is also a jemalloc bug: https://github.com/jemalloc/jemalloc/issues/1237

If using nixpkgs before this commit everything works.

I suggest not building Rust with jemalloc.

### Steps to reproduce



## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-43-generic, Ubuntu, 18.04.1 LTS (Bionic Beaver)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"1809-18.09.932.09195057114, nixpkgs-19.03pre155767.8070a6333f3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54183
