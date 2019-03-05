From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mate: cleanup
Date: Tue, 05 Mar 2019 03:23:27 +0000
Message-ID: <56774.rc262334784@nixpkgs.nixlore.dev>
In-Reply-To: <56774.rc262244237@nixpkgs.nixlore.dev>
References: <56774@nixpkgs.nixlore.dev> <56774.rc262244237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56774#discussion_r262334784
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/mate.nix b/nixos/modules/services/x11/desktop-managers/mate.nix
> @@ -78,9 +75,6 @@ in
>          # Add mate-control-center paths to some XDG variables because its schemas are needed by mate-settings-daemon, and mate-settings-daemon is a dependency for mate-control-center (that is, they are mutually recursive)
>          ${addToXDGDirs pkgs.mate.mate-control-center}
>  
> -        # Update user dirs as described in http://freedesktop.org/wiki/Software/xdg-user-dirs/
> -        ${pkgs.xdg-user-dirs}/bin/xdg-user-dirs-update

Ahh, I didn't notice the `xdg-user-dirs` in `systemPackages`. But I don't really get how that even works, because I thought putting packages in `systemPackages` would just make them available in /run/current-system/sw.

Oh I bet mate automatically runs the binary if it finds it! If so I feel like a purer solution would be to patch mate for it not to depend on the system path for this.
