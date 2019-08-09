From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add dunst service
Date: Fri, 09 Aug 2019 15:14:34 +0000
Message-ID: <58209.rc312527104@nixpkgs.nixlore.dev>
In-Reply-To: <58209.rc312493732@nixpkgs.nixlore.dev>
References: <58209@nixpkgs.nixlore.dev> <58209.rc312493732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58209#discussion_r312527104
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/dunst.nix b/nixos/modules/services/x11/dunst.nix
> @@ -0,0 +1,141 @@
> [...]
> +    iconPath = builtins.concatStringsSep ":" cfg.iconDirs;
> +
> +    wrapper-args = "-config ${pkgs.writeText "dunstrc" dunstConfig} -icon_path ${iconPath} ${cfg.extraCliOptions}";
> +
> +    dunst-wrapper = pkgs.dunst.overrideAttrs (oldAttrs: {
> +      postInstall = oldAttrs.postInstall + ''
> +          wrapProgram $out/bin/dunst \
> +            --add-flags ${escapeShellArg wrapper-args}

Ahh right. it's a bit ugly but give `ExecStart = [ "" "${pkgs.dunst...` a try
