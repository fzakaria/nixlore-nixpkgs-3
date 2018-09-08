From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Impossible to easily upgrade NixOS from <=17.09 to 18.09
Date: Sat, 08 Sep 2018 18:37:06 +0000
Message-ID: <46387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46387
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Since 18.09 now forces people to update their Nix version to 2.0 (see https://github.com/NixOS/nixpkgs/pull/45779), only people running a 18.03 system will actually be able to smoothly upgrade with the default update procedure (upgrade channel, nixos-rebuild). Reason being that in versions <=17.09 the default Nix daemon version is <2.0, which means that even if you install a Nix 2.0 client, it won't succeed due to the daemon/client mismatch (see https://github.com/NixOS/nixpkgs/issues/42319).

## Potential solutions
- Improve upgrade instructions to mention that people need to do a 2-step upgrade process through 18.03
- (partial solution) Don't force people on Nix 2.0 until a later release, such that this will only be a problem when upgrading from <=17.09 to 19.03

Preferably both of those

## Workarounds
- Upgrade via 18.03
- Boot into the installer and call nixos-install
- Set nix.package = <nix 2> before upgrading

In my opinion we should revert the 2.0 forcing anyways, there's just too many problems with 2.0 yet to be addressed. There's been already 2 people in IRC with super annoying Nix upgrade process bugs since the bump 2 weeks ago.

Ping @samueldr @vcunat @grahamc @lheckemann @symphorien @ElvishJerricco

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46387
