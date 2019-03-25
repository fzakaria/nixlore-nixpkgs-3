From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add dunst service
Date: Mon, 25 Mar 2019 17:43:02 +0000
Message-ID: <58209.rc268771154@nixpkgs.nixlore.dev>
In-Reply-To: <58209.patch.96440760a5ec@nixpkgs.nixlore.dev>
References: <58209@nixpkgs.nixlore.dev> <58209.patch.96440760a5ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58209#discussion_r268771154
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/dunst.nix b/nixos/modules/services/x11/dunst.nix
> @@ -0,0 +1,285 @@
> [...]
> +    iconPath = builtins.concatStringsSep ":" cfg.iconDirs;
> +  
> +    wrapper-args = "-config ${builtins.toFile "dunstrc" dunstConfig} -icon_path ${iconPath} ${cfg.extraCliOptions}";
> +
> +    dunst-wrapper = pkgs.dunst.overrideAttrs (oldAttrs: {
> +      postInstall = oldAttrs.postInstall + ''
> +          wrapProgram $out/bin/dunst \
> +            --add-flags '${wrapper-args}'

Thanks!
