From: "samlich" <samlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pymol: 2.1.0 -> 2.3.0
Date: Sat, 25 Jan 2020 20:08:52 +0000
Message-ID: <78437.rc370953231@nixpkgs.nixlore.dev>
In-Reply-To: <78437.rc370926185@nixpkgs.nixlore.dev>
References: <78437@nixpkgs.nixlore.dev> <78437.rc370926185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78437#discussion_r370953231
X-GitHub-Login: samlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/pymol/default.nix b/pkgs/applications/science/chemistry/pymol/default.nix
> @@ -18,35 +13,44 @@ let
> [...]
>    '';
>  
>    meta = {
>      description = description;
>      homepage = https://www.pymol.org/;
> -    license = licenses.psfl;
> -    broken = true;
> +    license = lib.licenses.psfl;

Oops, thanks for checking that. It seems to be a slightly modified MIT license. They add more explicitly that you can distribute modified copies, and clarify that the license only applies to built-in documentation rather than any other documentation Schroedinger may provide/sell.
