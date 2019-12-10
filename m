From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Tue, 10 Dec 2019 21:44:36 +0000
Message-ID: <53843.rc356294042@nixpkgs.nixlore.dev>
In-Reply-To: <53843.patch.8dc5ff7dcfd1@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev> <53843.patch.8dc5ff7dcfd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#discussion_r356294042
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
> @@ -86,23 +86,14 @@ in
> [...]
> -              Default desktop manager (${defaultDM}) not found at evaluation time.
> -              These are the known valid session names:
> -                ${concatMapStringsSep "\n  " (w: "services.xserver.desktopManager.default = \"${w.name}\";") cfg.session.list}
> -              It's also possible the default can be found in one of these packages:
> -                ${concatMapStringsSep "\n  " (p: p.name) config.services.xserver.displayManager.extraSessionFilePackages}
> -            '' defaultDM;
> +        description = ''
> +          Deprecated: Please use <xref linkend="opt-services.xserver.displayManager.defaultSession"/> instead.

can the `Deprecated` be bold?
