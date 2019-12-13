From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: refactor with a wrapper
Date: Fri, 13 Dec 2019 13:08:02 +0000
Message-ID: <75247.rc357636342@nixpkgs.nixlore.dev>
In-Reply-To: <75247.patch.d467c59825b9@nixpkgs.nixlore.dev>
References: <75247@nixpkgs.nixlore.dev> <75247.patch.d467c59825b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75247#discussion_r357636342
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/wrapper.nix b/pkgs/applications/window-managers/sway/wrapper.nix
> @@ -0,0 +1,54 @@
> [...]
> +    name = "sway-base-wrapped";
> +    paths = (optional withBaseWrapper [baseWrapper]) ++ [swayPackage];
> +  };
> +in
> +symlinkJoin {
> +  name = "sway";
> +
> +  paths = [swayJoined];

This package uses 2x `symlinkJoin` and we don't need to join anything here. It would be great if we would only need to use it once to add the `baseWrapper`.
