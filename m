From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mate: use upstream session
Date: Mon, 17 Feb 2020 13:13:04 +0000
Message-ID: <80066.rc380173798@nixpkgs.nixlore.dev>
In-Reply-To: <80066.patch.af73425b825c@nixpkgs.nixlore.dev>
References: <80066@nixpkgs.nixlore.dev> <80066.patch.af73425b825c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80066#discussion_r380173798
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/mate.nix b/nixos/modules/services/x11/desktop-managers/mate.nix
> @@ -44,35 +44,32 @@ in
> [...]
> -        # Add mate-control-center paths to some XDG variables because its schemas are needed by mate-settings-daemon, and mate-settings-daemon is a dependency for mate-control-center (that is, they are mutually recursive)
> -        ${addToXDGDirs pkgs.mate.mate-control-center}
> +          # Add mate-control-center paths to some XDG variables because its schemas are needed by mate-settings-daemon, and mate-settings-daemon is a dependency for mate-control-center (that is, they are mutually recursive)
> +          ${addToXDGDirs pkgs.mate.mate-control-center}
> +      fi
> +    '';
>  
> -        ${pkgs.mate.mate-session-manager}/bin/mate-session ${optionalString cfg.debug "--debug"} &

With this change I suppose that  `services.xserver.desktopManager.mate.debug` is useless. Should it be removed too?
