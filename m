From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make pkgs.nixos and pkgs.nixosTest pure wrt NIXOS_EXTRA_MODULE_PATH
Date: Tue, 11 Dec 2018 00:51:09 +0000
Message-ID: <51852.rc240437968@nixpkgs.nixlore.dev>
In-Reply-To: <51852.patch.21b0ca42b6c9@nixpkgs.nixlore.dev>
References: <51852@nixpkgs.nixlore.dev> <51852.patch.21b0ca42b6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51852#discussion_r240437968
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
> @@ -72,15 +72,24 @@ in
>          else overlays homeOverlaysDir
>        else []
>  
> +  # An impurity in NixOS to pass on when invoking pkgs.nixos,
> +  # pkgs.nixosTest, pkgs.nixosTests.
> +, nixosExtraModules ? let e = builtins.getEnv "NIXOS_EXTRA_MODULE_PATH";

I would maybe call this `nixosTestExtraModules` so it doesn't just sound like some layer violation.
