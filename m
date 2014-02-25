From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wicd ping bug
Date: Tue, 25 Feb 2014 12:16:23 +0000
Message-ID: <1834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1834
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I've solved a bug. If I use `wicd` as network connections manager, I get big ping problem and slow speed in several apps like `steam`, `dwb`, `nix-channel --update`. But not in `firefox` and `chromium`. They work fine.
So I mean, that I have 50 Mb/s, and `steam` was downloading files with the speed 100 KB/s. And `dwb` was working like loading 10% of the page, and then waiting for other part for several seconds.

The solution of this problem is to use `NetworkManager` (or any other manager, but I didn't check) instead of `wicd`. But the cause of the trouble I don't know.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1834
