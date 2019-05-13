From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deepin.dde-file-manager: init at 4.8.6.2
Date: Mon, 13 May 2019 19:13:32 +0000
Message-ID: <61366.rc283494353@nixpkgs.nixlore.dev>
In-Reply-To: <61366.patch.e645c763b474@nixpkgs.nixlore.dev>
References: <61366@nixpkgs.nixlore.dev> <61366.patch.e645c763b474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61366#discussion_r283494353
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dde-file-manager/default.nix b/pkgs/desktops/deepin/dde-file-manager/default.nix
> @@ -0,0 +1,235 @@
> [...]
> +      dde-desktop/data/applications/dde-computer.desktop
> +
> +    sed -i -e "s,/usr/lib/gvfs/gvfsd,${gvfs}/libexec/gvfsd," \
> +      dde-file-manager-lib/gvfs/networkmanager.cpp
> +
> +    # I do not know yet how to fix the ocurrence of QString("/etc/xdg/%1/%2") in 
> +    #   dde-file-manager-lib/interfaces/dfmsettings.cpp
> +    # Should it be fixed somehow, or can it stay as it is?

Probably needs another patch to load things from `XDG_CONFIG_DIRS` I think.
