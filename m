From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/systemd.nix:_don=E2=80=99t_require_online?= =?utf-8?q?_for_multi-user.target?=
Date: Sat, 08 Aug 2020 15:25:16 +0000
Message-ID: <86273.c670941319@nixpkgs.nixlore.dev>
In-Reply-To: <86273@nixpkgs.nixlore.dev>
References: <86273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86273#issuecomment-670941319
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool :)

Hmm, I can't think of any reason any service _should_ order after `multi-user.target`... However, I can think of a reason for making it happen earlier: so that the boot time numbers don't confuse people :grin:

I guess it depends on the use case - if you're running a server, you might well be interested in the "boot time" until the server is reachable from the outside. But it's not what most people would think of as boot time.

So in conclusion - we should probably have `multi-user.target` after `network.target` rather than `network-online.target`, but we need to be careful before making the change.
