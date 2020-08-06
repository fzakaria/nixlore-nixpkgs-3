From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/systemd.nix:_don=E2=80=99t_require_online?= =?utf-8?q?_for_multi-user.target?=
Date: Thu, 06 Aug 2020 16:46:53 +0000
Message-ID: <86273.c670045823@nixpkgs.nixlore.dev>
In-Reply-To: <86273@nixpkgs.nixlore.dev>
References: <86273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86273#issuecomment-670045823
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gloaming On most systems, you shouldn't have to connect to a network just to reach the login screen. You still need to have the network interfaces up (network.target) though, but that's not what this PR did (network-online.target). If multi-user.target automatically implies network-online.target, what's the point of having network-online.target? From systemd docs:

> **network-online.target**
> Note the distinction between this unit and network.target. This unit is an active unit (i.e. pulled in by the consumer rather than the provider of this functionality) and pulls in a service which possibly adds substantial delays to further execution. In contrast, network.target is a passive unit (i.e. pulled in by the provider of the functionality, rather than the consumer) that usually does not delay execution much. Usually, network.target is part of the boot of most systems, while network-online.target is not, except when at least one unit requires it. Also see Running Services After the Network is up for more information.

https://www.freedesktop.org/software/systemd/man/systemd.special.html#network-online.target

Of course, you might still have to connect to the network later on, but that shouldn't block starting X11 / Wayland. 4s on my system might not seem like a lot, but on some worse network cards (like found on rpi0w), or worse connections, this can easily be 10+.

Note that this PR was reverted, since it broke tests which incorrectly assume `multi-user.target` = `network-online.target`.
