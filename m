From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Tue, 10 Dec 2019 20:56:58 +0000
Message-ID: <53843.rc356272933@nixpkgs.nixlore.dev>
In-Reply-To: <53843.patch.8dc5ff7dcfd1@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev> <53843.patch.8dc5ff7dcfd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#discussion_r356272933
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -117,93 +108,43 @@ let
> [...]
> -        Type=XSession
> -        TryExec=${cfg.displayManager.session.script}
> -        Exec=${cfg.displayManager.session.script} "${n}"
> -        Name=${n}
> -        Comment=
> -        EODESKTOP
> -      '') names}
> +      mkdir -p "$out/share/"{xsessions,wayland-sessions}

The if below that does the `lndir` does this for `wayland-sessions` but not `xsessions`.
Can you drop this and add `mkdir` to the xsessions `if`?
