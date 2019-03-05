From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mate: cleanup
Date: Tue, 05 Mar 2019 02:13:42 +0000
Message-ID: <56774.rc262323335@nixpkgs.nixlore.dev>
In-Reply-To: <56774.rc262244237@nixpkgs.nixlore.dev>
References: <56774@nixpkgs.nixlore.dev> <56774.rc262244237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56774#discussion_r262323335
X-GitHub-Login: worldofpeace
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

I see all user directories in a vm with this branch.

![screenshot from 2019-03-04 21 12 24](https://user-images.githubusercontent.com/28888242/53775946-32fa9e00-3eec-11e9-939e-30a79e126c9f.png)
