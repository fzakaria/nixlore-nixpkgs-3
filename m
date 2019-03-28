From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] colorls: init at 1.1.1
Date: Thu, 28 Mar 2019 14:00:37 +0000
Message-ID: <58289.rc270015817@nixpkgs.nixlore.dev>
In-Reply-To: <58289.patch.c037912bd50c@nixpkgs.nixlore.dev>
References: <58289@nixpkgs.nixlore.dev> <58289.patch.c037912bd50c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58289#discussion_r270015817
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/colorls/default.nix b/pkgs/tools/misc/colorls/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  name = "${gemName}-${version}";
> +  source.sha256 = "ac553738fc05778a6683cd66ca533a879e521f8a3673e3fa2c0c9b5c40572194";
> +  buildInputs = [ clocale filesize manpages rainbow ];
> +  postInstall = ''
> +    mkdir -p $out/share/fonts
> +    cp ${nerdFont} "$out/share/fonts/"
> +    printf '\033[0;31m' # red
> +    echo "You may need to run fc-cache -r and/or open a new terminal for fonts to work"

I am not sure if this works on nixos -- you need to put the package in `fonts.fonts` iirc. I would rather not put nerdfonts in this package, and let the user install the nerdfonts (which are already in nixpkgs elsewhere) by themselves. It is nice of you to warn them that action is needed in this respect, but normal users will not see this message; instead, I would put such a comment in `meta.longDescription`. It will appear on https://nixos.org/nixos/packages.html.
