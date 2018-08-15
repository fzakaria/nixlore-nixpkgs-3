From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freedesktop modules: init
Date: Wed, 15 Aug 2018 12:56:29 +0000
Message-ID: <45058.rc210258632@nixpkgs.nixlore.dev>
In-Reply-To: <45058.patch.1b11fdd0df22@nixpkgs.nixlore.dev>
References: <45058@nixpkgs.nixlore.dev> <45058.patch.1b11fdd0df22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45058#discussion_r210258632
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/mime.nix b/nixos/modules/config/xdg/mime.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  config = mkIf config.xdg.mime.enable {
> +    environment.pathsToLink = [ "/share/mime" ];
> +
> +    environment.extraSetup = ''
> +      XDG_DATA_DIRS=$out/share ${pkgs.shared-mime-info}/bin/update-mime-database -V $out/share/mime > /dev/null
> +
> +      ${pkgs.desktop-file-utils}/bin/update-desktop-database $out/share/applications

This should be probably separate from mime module. After all, the applications dir is also used by [desktop-entry-spec](https://specifications.freedesktop.org/desktop-entry-spec/desktop-entry-spec-latest.html) and [menu-spec](https://specifications.freedesktop.org/menu-spec/menu-spec-latest.html).
