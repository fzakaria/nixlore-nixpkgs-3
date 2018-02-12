From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screenkey: 0.2 -> 0.9
Date: Mon, 12 Feb 2018 16:01:49 +0000
Message-ID: <34898.rc167600494@nixpkgs.nixlore.dev>
In-Reply-To: <34898.patch.250cd4b8f6fb@nixpkgs.nixlore.dev>
References: <34898@nixpkgs.nixlore.dev> <34898.patch.250cd4b8f6fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34898#discussion_r167600494
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -18788,33 +18788,46 @@ EOF
> [...]
> +
> +    iconPkg = pkgs.tango-icon-theme;
> +
> +    preFixup = ''
> +      $(mkdir -p $out/share/icons/hicolor; cd ${iconPkg}/share/icons/Tango; cp -R . $out/share/icons/hicolor)
> +      wrapProgram $out/bin/screenkey \
> +        --unset XMODIFIERS \
> +        --prefix XDG_DATA_DIRS : "$out/share"

Would `--prefix XDG_DATA_DIRS : ${iconPkg}/share/` also work here?
