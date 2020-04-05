From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] display-manager: systemd-udev-settle serves no purpose, boot 10% faster
Date: Sun, 05 Apr 2020 14:53:51 +0000
Message-ID: <25311.c609428846@nixpkgs.nixlore.dev>
In-Reply-To: <25311@nixpkgs.nixlore.dev>
References: <25311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25311#issuecomment-609428846
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commenting on your commit message, we are not actually doing anything wrong. We have a race condition, where gdm starts up before udev has had the time to properly set permissions on the /dev/dri/card0 device. By using 'systemd-udev-settle', we are a introducing an artificial delay that allows it catch up and do its thing.

I believe the gnome guys are working on a proper way to handle this (have gdm wait for things to be OK instead of throwing a hissyfit).

If we introduce ordering, we will not hit the race condition.

Another way we can probably work around this is by having the `drm` kernel module loaded early as part of the initramfs but again, we really are just masking the issue.
