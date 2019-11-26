From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] feat: add cinnamon
Date: Tue, 26 Nov 2019 13:44:29 +0000
Message-ID: <74242.rc350748341@nixpkgs.nixlore.dev>
In-Reply-To: <74242.patch.d4742a1e93d9@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev> <74242.patch.d4742a1e93d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242#discussion_r350748341
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/nixos-cinnamon/default.nix b/pkgs/desktops/nixos-cinnamon/default.nix
> @@ -0,0 +1,12 @@
> +self: super:
> +
> +{
> +  cinnamon = super.callPackage ./cinnamon { };
> +  cinnamon-desktop = super.callPackage ./cinnamon-desktop { };
> +  cinnamon-menus = super.callPackage ./cinnamon-menus { };
> +  cinnamon-session = super.callPackage ./cinnamon-session { gconf = super.gnome2.GConf; };

Does this still require GConf? It has been deprecated over 8 years ago.
