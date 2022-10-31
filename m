From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alacritty won't start - found no glX extensions
Date: Mon, 31 Oct 2022 05:10:08 +0000
Message-ID: <80702.c1296549579@nixpkgs.nixlore.dev>
In-Reply-To: <80702@nixpkgs.nixlore.dev>
References: <80702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80702#issuecomment-1296549579
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to work for `sway` and fixing this at the launcher level probably also fixes a lot of other packages, too...
```
set $term          nixGLIntel alacritty
set $menu          'dmenu_path | wofi --show dmenu -i | xargs swaymsg exec nixGLIntel --'
```
