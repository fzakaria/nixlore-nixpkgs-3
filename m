From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] New Fontconfig NixOS module, with fontconfig-ultimate
Date: Sun, 07 Dec 2014 15:28:21 +0000
Message-ID: <5194.c65940780@nixpkgs.nixlore.dev>
In-Reply-To: <5194@nixpkgs.nixlore.dev>
References: <5194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5194#issuecomment-65940780
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IIRC I read somewhere that Xft.dpi is only for some leagcy applications and is best set to 96.

All the `Xft` Xresources are _supposed_ to be for legacy applications, but even the latest Firefox uses them. In particular, `Xft.dpi` only needs to be set if we are forcing fonts to be rendered at a different DPI than the X server uses. (There is an option for this in Fontconfig for applications that respect that.) If you are rendering fonts at the X server's native DPI, there should be no need to set the DPI anywhere.

> `includeUserConf`: we do this twice now, beware: `${fontconfig}/etc/fonts/fonts.conf` and the nixos module. I don't see why one way is noticeably better than the other, but we shouldn't do it twice.

If we use only the host's configuration on non-NixOS systems, I say we should do it only in NixOS. That way, we can change things later without forcing a rebuild. Either way we go, we'll force a rebuild now.
