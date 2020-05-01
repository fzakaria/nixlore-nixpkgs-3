From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/systemd.nix:_don=E2=80=99t_require_online?= =?utf-8?q?_for_multi-user.target?=
Date: Fri, 01 May 2020 10:17:23 +0000
Message-ID: <86273.c622331318@nixpkgs.nixlore.dev>
In-Reply-To: <86273@nixpkgs.nixlore.dev>
References: <86273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86273#issuecomment-622331318
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `multi-user.target` should pull in `network.target` so it shouldn't be necessary. This fix is actually wrong. It should instead have been: `systemd.targets.network.wantedBy = [ "multi-user.target" ];`

I don't think so. `geoclue2` strictly requires the network to be up, as it stumbles over its feet when doing a DNS lookup on startup. The `network-online.target` is what should be used in this cases, via `Wants=network-online.target` - please refer to https://www.freedesktop.org/software/systemd/man/systemd.special.html#network-online.target.

If this is added to `geoclue2.service`, it'll pull in `network-online.target`, which will pull in `network.target`, and if `geoclue2.service` is part of `multi-user.target`, `multi-user.target` will depend on the network-related targets transitively.

We shouldn't manually add `network*.target` units to `multi-user.target`, so a NAK on this one.
