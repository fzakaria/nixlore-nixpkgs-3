From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abcde: use python3 eyeD3
Date: Fri, 21 Feb 2020 22:34:17 +0000
Message-ID: <80752.rc382838321@nixpkgs.nixlore.dev>
In-Reply-To: <80752.patch.15ad2d77ddf1@nixpkgs.nixlore.dev>
References: <80752@nixpkgs.nixlore.dev> <80752.patch.15ad2d77ddf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80752#discussion_r382838321
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18119,7 +18119,7 @@ in
>    aacgain = callPackage ../applications/audio/aacgain { };
>  
>    abcde = callPackage ../applications/audio/abcde {
> -    inherit (pythonPackages) eyeD3;
> +    inherit (python3Packages) eyeD3;

If eyeD3 is used only as application, then it should not be in `python-packages.nix`.
