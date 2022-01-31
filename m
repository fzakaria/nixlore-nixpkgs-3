From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cursor is too tiny on HiDPI displays
Date: Mon, 31 Jan 2022 11:02:18 +0000
Message-ID: <34603.c1025616898@nixpkgs.nixlore.dev>
In-Reply-To: <34603@nixpkgs.nixlore.dev>
References: <34603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34603#issuecomment-1025616898
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use River on NixOS with XWayland disabled, and I've always suffered from this issue.

I just realizing adding `gnome.adwaita-icon-theme` seems to set the`XCURSOR_SIZE` env var and adds `Adwaita` to `/run/current-system/sw/share/icons`, which fixed the cursor size for me on Firefox and such.

But it's still ridiculously small on Electron apps (I use `element-desktop`) like others have said.
