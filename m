From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] GNOME 3.16
Date: Thu, 16 Apr 2015 18:39:17 +0000
Message-ID: <7357.c93810910@nixpkgs.nixlore.dev>
In-Reply-To: <7357@nixpkgs.nixlore.dev>
References: <7357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7357#issuecomment-93810910
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a minimal test build and it looks pretty good when booted on metal (even though in vm, it crashes a lot for me).
Now, when trying to build with more of my system packages, it pulls in a lot of gnome-3.12 (shell, config-center, aso...). I managed to get around this by setting gnome3 = pkgs.gnome3_16; in packageOverrides (in addition to environment.gnome3.packageSet = pkgs.gnome3_16), but then I also had to stub out gnome_icon_theme and gnome_icon_theme_symbolic. I'm not sure what could be done about this.

Thanks @lethalman for taking this on; please consider not force-pushing, it would make tracking your progress a lot easier. You can still squash the commits later, if nessecary.
