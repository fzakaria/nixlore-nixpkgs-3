From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_28: init at 1.28rc1
Date: Tue, 22 Dec 2026 03:57:09 +0000
Message-ID: <603867.rc5011487930@nixpkgs.nixlore.dev>
In-Reply-To: <603867.patch.118343d0e36d@nixpkgs.nixlore.dev>
References: <603867@nixpkgs.nixlore.dev> <603867.patch.118343d0e36d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603867#discussion_r5011487930
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222035709.NcG9U65_Scny1dL5C1Az0oNmRCiXztmNBufA1I_Fbnk@z>

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6223,6 +6223,11 @@ with pkgs;
>      go = buildPackages.go_1_27;
>    };
>  
> +  go_1_28 = callPackage ../development/compilers/go/1.28.nix { };

if you want to avoid the vet failure, you can use the same `inherit` hack as above. but im not opposed to just bypassing ci since that's ugly as fuck. shrug.
