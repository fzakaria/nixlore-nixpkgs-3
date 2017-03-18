From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okular: missing gschemas
Date: Sat, 18 Mar 2017 17:47:33 +0000
Message-ID: <23474.c287562402@nixpkgs.nixlore.dev>
In-Reply-To: <23474@nixpkgs.nixlore.dev>
References: <23474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23474#issuecomment-287562402
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a little more investigation:

1. Instead of (very hacky) patches we should just require everyone to properly use `wrapGAppsHook` instead of custom wrappers; it should also add `dconf` by default to ensure GTK can save its settings;
2. Qt 5 does actually have a dependency on GTK3 now (in `nix-store -qR`) so what about adding needed additional wrapping to `wrapQtProgram`? One needs to add paths to GTK3 gsettings schemas and GIO paths to dconf; I'll try to do it later if @ttuegel agrees with the general direction.
