From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome: Fix the issue `Using the 'memory' GSettings backend issue`
Date: Tue, 25 Jul 2017 02:54:01 +0000
Message-ID: <26113.c317613959@nixpkgs.nixlore.dev>
In-Reply-To: <26113@nixpkgs.nixlore.dev>
References: <26113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26113#issuecomment-317613959
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to fix `gnome-system-monitor` and adding the dconf GIO variable did not seem to help. On the other hand just a simple `wrapGAppsHook` did work.

Additionally, the wrapping should specify a separator:

`--prefix GIO_EXTRA_MODULES : "${dconf}/lib/gio/modules"` instead of `--prefix GIO_EXTRA_MODULES "${dconf}/lib/gio/modules"`
