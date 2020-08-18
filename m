From: "hpfr" <hpfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontconfig: Enable color emoji as a fallback
Date: Tue, 18 Aug 2020 06:13:27 +0000
Message-ID: <86601.c675276256@nixpkgs.nixlore.dev>
In-Reply-To: <86601@nixpkgs.nixlore.dev>
References: <86601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86601#issuecomment-675276256
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I determined that only the rules rejecting fallback fonts like DejaVu were necessary in the system-level `local.conf` option. The other rules can be at the user level.

I've learned enough about the config format, but I'm having a new issue. Using benley's config I get pretty much perfect emoji support, except in `rofi` and `dunst`, which render emoji extremely small, for some reason. Maybe they share some rendering method incompatible with the latest fontconfig, but fontconfig doesn't appear to have changed on nixos-unstable recently, so I'm not sure what happened. If someone else could test benley's config with `rofi` I'd appreciate it.

The two yellow dots at the end are emoji.

![2020-08-17-10-41-11-screenshot](https://user-images.githubusercontent.com/44043764/90415137-4664df00-e076-11ea-89dc-c81324605ccd.png)
