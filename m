From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/boot: rename network interfaces already in stage 1
Date: Sun, 22 Apr 2018 12:24:28 +0000
Message-ID: <39329.c383377768@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329#issuecomment-383377768
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice. LGTM in principle, but in practice enabling this will break a lot of configs. E.g. I use initrd networking it a bunch of NixOS configs and applying this would break those configs silently until the next reboot, which would fail to boot.

I think NixOS at the very least needs `configVersion` (like `stateVersion`) to merge this safely. And it just so happens that ATM I'm trying to push `configVersion` to NixOS, but it depends on #39048 (and the next step is https://github.com/oxij/nixpkgs/commits/nixos/warn-missing-stateversion, and only then the `configVersion` patchset).
