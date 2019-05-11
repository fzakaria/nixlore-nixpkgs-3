From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electrum: 3.3.4 -> 3.3.5 (not your typical version bump)
Date: Sat, 11 May 2019 12:51:15 +0000
Message-ID: <61211.c491508529@nixpkgs.nixlore.dev>
In-Reply-To: <61211@nixpkgs.nixlore.dev>
References: <61211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61211#issuecomment-491508529
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Review per https://nixos.org/nixpkgs/manual/#reviewing-contributions-package-updates

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [x] all depending packages build: *I haven't found any*

Notes on testing:
- Tested electrum with https://github.com/Mic92/nix-review on nixos-unstable in xfce.
- Used so-called "watching-only wallet" (no private keys). Listing addresses, transactions, history etc. works -- apparently without problem. Conversion of wallet value to fiat currency works.
- The patched `.desktop` file works, i.e., it starts the problem as expected.
- Not tested doing any transactions.

General comments:
- Notifying electrum maintainers: @ehmry @joachifm @np 
- This pull request touches `python3Packages.aiorpcx`, which has no maintainer.
- Licenses are still correct (still MIT for both `electrum` and `python3Packages.aiorpcx`).
- The strange PATH that is set in the upstream .desktop file looks to me like a debugging leftover. Maybe upstream remove it if a patch is provided to them.
- Summary: To me this appears suitable for merging :+1:
