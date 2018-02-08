From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma: 5.11.5 -> 5.12.1
Date: Thu, 08 Feb 2018 09:46:18 +0000
Message-ID: <34726.rc166878716@nixpkgs.nixlore.dev>
In-Reply-To: <34726.patch.1de98e85681e@nixpkgs.nixlore.dev>
References: <34726@nixpkgs.nixlore.dev> <34726.patch.1de98e85681e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34726#discussion_r166878716
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-workspace/plasma-workspace.patch b/pkgs/desktops/plasma-5/plasma-workspace/plasma-workspace.patch
> @@ -891,10 +875,12 @@ index 417a87d4..3f62745a 100644
> [...]
>   fi
> + sysConfigDirs=${XDG_CONFIG_DIRS:-/etc/xdg}
>   
> +-# We need to create config folder so we can write startupconfigkeys
>  -mkdir -p $configDir
>  +# Set the default GTK 3 theme
> -+gtk3_settings="$XDG_CONFIG_HOME/gtk-3.0/settings.ini"
> ++_settings="$XDG_CONFIG_HOME/gtk-3.0/settings.ini"

Also looks not good.
