From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: refactor with a wrapper
Date: Fri, 13 Dec 2019 12:58:50 +0000
Message-ID: <75247.rc357633064@nixpkgs.nixlore.dev>
In-Reply-To: <75247.patch.d467c59825b9@nixpkgs.nixlore.dev>
References: <75247@nixpkgs.nixlore.dev> <75247.patch.d467c59825b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75247#discussion_r357633064
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/wrapper.nix b/pkgs/applications/window-managers/sway/wrapper.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  swayJoined = symlinkJoin {
> +    name = "sway-base-wrapped";
> +    paths = (optional withBaseWrapper [baseWrapper]) ++ [swayPackage];
> +  };
> +in
> +symlinkJoin {
> +  name = "sway";

I think this should be `pname` (or `name = "sway-${sway-unwrapped.version}"` if that doesn't work with `symlinkJoin`).
