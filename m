From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: enable by default
Date: Sat, 13 Jun 2026 20:21:59 +0000
Message-ID: <477049.r4491989037@nixpkgs.nixlore.dev>
In-Reply-To: <477049@nixpkgs.nixlore.dev>
References: <477049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477049#pullrequestreview-4491989037
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613202159.ZQpFsWO048Cyz-qgaoGrppRPkijckw_ueg_KjcPeJe0@z>

We still have some modules using `networking.firewall.{extraCommands, extraStopCommands}` don't support nftables.

- [x] [keepalived](https://github.com/NixOS/nixpkgs/blob/5a8102536e85b60f77a54e5113094cc76d3ff222/nixos/modules/services/networking/keepalived/default.nix#L328-L339) #457523
- [ ] [redsocks](https://github.com/NixOS/nixpkgs/blob/5a8102536e85b60f77a54e5113094cc76d3ff222/nixos/modules/services/networking/redsocks.nix#L282-L292)
- [ ] [zapret](https://github.com/NixOS/nixpkgs/blob/5a8102536e85b60f77a54e5113094cc76d3ff222/nixos/modules/services/networking/zapret.nix#L186-L204) #364313

Also in some nixos tests like https://github.com/NixOS/nixpkgs/blob/df15ad15036d926b9c8361c8f26c6d153c46af7d/nixos/tests/networking/networkd-and-scripted.nix#L872
