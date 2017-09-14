From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arelle: add py3to2 as a buildInput
Date: Thu, 14 Sep 2017 20:32:11 +0000
Message-ID: <29388.rc139003706@nixpkgs.nixlore.dev>
In-Reply-To: <29388.rc138987024@nixpkgs.nixlore.dev>
References: <29388@nixpkgs.nixlore.dev> <29388.rc138987024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29388#discussion_r139003706
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -99,6 +99,8 @@ in {
>  
>    acoustics = callPackage ../development/python-modules/acoustics { };
>  
> +  py3to2 = callPackage ../development/python-modules/3to2 { };
> +  # Left for backwards compatibility
>    "3to2" = callPackage ../development/python-modules/3to2 { };

`"3to2" = self.py3to2;`
