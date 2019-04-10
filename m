From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trellis, yosys, nextpnr: update
Date: Wed, 10 Apr 2019 19:40:45 +0000
Message-ID: <59237.rc274125785@nixpkgs.nixlore.dev>
In-Reply-To: <59237.rc274123329@nixpkgs.nixlore.dev>
References: <59237@nixpkgs.nixlore.dev> <59237.rc274123329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59237#discussion_r274125785
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/nextpnr/default.nix b/pkgs/development/compilers/nextpnr/default.nix
> @@ -1,11 +1,7 @@
> [...]
> -, boost, python3
> +, boost, python3, eigen
>  , icestorm, trellis
> -
> -# TODO(thoughtpolice) Currently the GUI build seems broken at runtime on my
> -# laptop (and over a remote X server on my server...), so mark it broken for
> -# now, with intent to fix later.
> -, enableGui ? false

For the record, the GUI is broken in the sense of "it's got some missing UI elements", not "it doesn't run and is completely unusable". I mean, it *is* unusable if you want to look at the floorplan, but it doesn't crash.

IIRC, the problem is the black background of the floorplan UX (where the wires are drawn) does not actually get drawn in -- this results in the black background becoming *fully transparent* and allowing you to "see through" it like a window pane. But the wires *do* still get drawn. And, because you normally, you know, have things *behind* a window (like your desktop wallpaper), the floorplan UX becomes unusable because you cannot see 3px wide wires on top of your background.

I assume this is perhaps something to do with a missing Qt module, theme, shader, something or another that means the Qt application can't find the resource to "bind" to that background, so it fails. Presumably someone with more Qt experience can figure it out...
