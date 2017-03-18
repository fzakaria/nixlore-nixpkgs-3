From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Define XCURSOR_PATH environment variable.
Date: Sat, 18 Mar 2017 22:20:36 +0000
Message-ID: <24005.rc106792669@nixpkgs.nixlore.dev>
In-Reply-To: <24005.rc106786713@nixpkgs.nixlore.dev>
References: <24005@nixpkgs.nixlore.dev> <24005.rc106786713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24005#discussion_r106792669
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
> @@ -42,6 +43,7 @@ in
>          GTK_PATH = [ "/lib/gtk-2.0" "/lib/gtk-3.0" ];
>          XDG_CONFIG_DIRS = [ "/etc/xdg" ];
>          XDG_DATA_DIRS = [ "/share" ];
> +        XCURSOR_PATH = [ "/share/icons" ];
>          MOZ_PLUGIN_PATH = [ "/lib/mozilla/plugins" ];

Well yes, that was my thinking too. There is already a TODO somewhere here that much of it is out of place. Probably it would be better if all desktops startup scripts use the desktop-specific environment definitions from a common place (or display managers?) . But I can't myself work on refactoring this.
