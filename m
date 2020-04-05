From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xfce: add update script
Date: Sun, 05 Apr 2020 08:22:20 +0000
Message-ID: <84292.rc403667142@nixpkgs.nixlore.dev>
In-Reply-To: <84292.patch.06ba312152e9@nixpkgs.nixlore.dev>
References: <84292@nixpkgs.nixlore.dev> <84292.patch.06ba312152e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84292#discussion_r403667142
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/mkXfceDerivation.nix b/pkgs/desktops/xfce/mkXfceDerivation.nix
> @@ -27,6 +27,8 @@ let
>      enableParallelBuilding = true;
>      outputs = [ "out" "dev" ];
>  
> +    pos = builtins.unsafeGetAttrPos "pname" args;

I believe my patch worked for me because it was in `meta`.
