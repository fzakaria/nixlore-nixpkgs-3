From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make QSettings use /run/current-system/sw/etc/xdg instead of /etc/xdg for global settings
Date: Wed, 29 Oct 2014 08:49:48 +0000
Message-ID: <4526.c60890187@nixpkgs.nixlore.dev>
In-Reply-To: <4526@nixpkgs.nixlore.dev>
References: <4526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4526#issuecomment-60890187
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think instead qt must be fixed to look into XDG_CONFIG_DIRS. I'm against adding an hack in nix just because upstream does not honor xdg standards. GNOME for example works fine because /run/current-system/sw/etc/xdg is in XDG_CONFIG_DIRS.
Please don't add an hack because of an upstream deficiency, rather patch qt.
