From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.affine: init at 2.2.1
Date: Sat, 24 Nov 2018 04:26:19 +0000
Message-ID: <50951.rc236032004@nixpkgs.nixlore.dev>
In-Reply-To: <50951.patch.440f19a36fee@nixpkgs.nixlore.dev>
References: <50951@nixpkgs.nixlore.dev> <50951.patch.440f19a36fee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50951#discussion_r236032004
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snug/default.nix b/pkgs/development/python-modules/snug/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    inherit pname version;
> +    sha256 = "15h74q6q4w960jfiyrj9zly65rizcqf15yknigj6dfyrla146zg4";
> +  };
> +
> +  # These files are read by setup.py to populate the description parameter,
> +  # but contain unicode characters (glyph icons) that give a decode error.
> +  # We just strip those.
> +  prePatch = ''

> Unicode issues can typically be fixed by including glibcLocales in buildInputs and exporting LC_ALL=en_US.utf-8. 

From the nixpkgs manual python section.
