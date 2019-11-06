From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Port gnome3 like tests to python and udisks2
Date: Wed, 06 Nov 2019 22:07:11 +0000
Message-ID: <72860.rc343353769@nixpkgs.nixlore.dev>
In-Reply-To: <72860.rc343271171@nixpkgs.nixlore.dev>
References: <72860@nixpkgs.nixlore.dev> <72860.rc343271171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72860#discussion_r343353769
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installed-tests/default.nix b/nixos/tests/installed-tests/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +with pkgs.lib;
> +
> +let
> +
> +  callInstalledTest = pkgs.newScope { inherit makeInstalledTest; };
> +
> +  makeInstalledTest =
> +    { tested               # Package to test. Needs to have an installedTests output

I did something different with the comments so they don't need to be aligned like this.
