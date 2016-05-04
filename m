From: "laktak" <laktak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cargo from nix "Failed to resolve address for https"
Date: Wed, 04 May 2016 21:03:53 +0000
Message-ID: <15232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15232
X-GitHub-Login: laktak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed `nix-env -i cargo rustc` on both OS X and Ubuntu.

`cargo build` succeeds on Ubuntu but I get the following error on OS X
```
$ cargo build --verbose
    Updating registry `https://github.com/rust-lang/crates.io-index`
failed to fetch `https://github.com/rust-lang/crates.io-index`

Caused by:
  [12/-1] Failed to resolve address for https: nodename nor servname provided, or not known
$ ping github.com
PING github.com (192.30.252.122): 56 data bytes
64 bytes from 192.30.252.122: icmp_seq=0 ttl=45 time=117.037 ms
64 bytes from 192.30.252.122: icmp_seq=1 ttl=45 time=116.741 ms
^C
--- github.com ping statistics ---
2 packets transmitted, 2 packets received, 0.0% packet loss
round-trip min/avg/max/stddev = 116.741/116.889/117.037/0.148 ms
```
I already reported the error in https://github.com/rust-lang/cargo/issues/2637 but it may be an issue with the nix distribution.
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  OS X 10.11.4
  Ubuntu 16.4
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  "16.09pre82477.0d5ff13"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15232
