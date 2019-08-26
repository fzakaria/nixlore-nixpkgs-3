From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-desktop: use yarn2nix-moretea
Date: Mon, 26 Aug 2019 18:00:35 +0000
Message-ID: <67514.rc317723835@nixpkgs.nixlore.dev>
In-Reply-To: <67514.patch.b840c964b8dd@nixpkgs.nixlore.dev>
References: <67514@nixpkgs.nixlore.dev> <67514.patch.b840c964b8dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67514#discussion_r317723835
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1922,7 +1922,9 @@ in
>  
>    ring-daemon = callPackage ../applications/networking/instant-messengers/ring-daemon { };
>  
> -  riot-desktop = callPackage ../applications/networking/instant-messengers/riot/riot-desktop.nix { };
> +  riot-desktop = callPackage ../applications/networking/instant-messengers/riot/riot-desktop.nix {
> +    yarn2nix = yarn2nix-moretea;

Please use `yarn2nix-moretea` directly.
