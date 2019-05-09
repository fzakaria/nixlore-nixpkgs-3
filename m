From: "glasserc" <glasserc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failing to build packages with Cargo nightly
Date: Thu, 09 May 2019 15:51:50 +0000
Message-ID: <61192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61192
X-GitHub-Login: glasserc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As of https://github.com/rust-lang/cargo/pull/6880, cargo now creates locks in `$CARGO_HOME/.cargo/.package-cache`. When trying to build some cargo packages using Rust nightly (from https://github.com/mozilla/nixpkgs-mozilla/), I've gotten failures such as https://gist.github.com/glasserc/ec065e3cf7706c13742dc16fb79a931b.

### Steps to reproduce

I hit this while trying to build Gecko using mozilla/nixpkgs-mozilla#175. With that patch applied, from within a checkout of Gecko, I ran: `nix-shell ../nixpkgs-mozilla/release.nix -A gecko.x86_64-linux.gcc  --command fish` (and got the output shown above).

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.40, NixOS, 19.03.172500.aade6ded796 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(ethan): `""`
 - channels(root): `"nixos-19.03.172500.aade6ded796"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61192
