From: "hdonnay" <hdonnay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 3 does not start with SDDM
Date: Fri, 03 Nov 2017 03:00:24 +0000
Message-ID: <24298.c341612904@nixpkgs.nixlore.dev>
In-Reply-To: <24298@nixpkgs.nixlore.dev>
References: <24298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24298#issuecomment-341612904
X-GitHub-Login: hdonnay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gsd-datetime` segfaults, which causes `gnome-session` to bail out, if you have automatic timezone management enabled. This can be undone via grubbing around with `dconf` on a tty: `dconf reset /org/gnome/desktop/datetime/automatic-timezone` (see #30022)

Any attempts by gnome to deal with user accounts seem to be broken on my system, as gdm lists nothing and the user control widget segfaults.
