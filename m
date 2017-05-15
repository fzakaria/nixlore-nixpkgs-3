From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mypy: 0.501 -> 0.511
Date: Mon, 15 May 2017 06:56:03 +0000
Message-ID: <25715.rc116420964@nixpkgs.nixlore.dev>
In-Reply-To: <25715.rc116155379@nixpkgs.nixlore.dev>
References: <25715@nixpkgs.nixlore.dev> <25715.rc116155379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25715#discussion_r116420964
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7144,7 +7144,7 @@ with pkgs;
>  
>    grabserial = callPackage ../development/tools/grabserial { };
>  
> -  mypy = callPackage ../development/tools/mypy { };
> +  mypy = python3Packages.callPackage ../development/tools/mypy { };

Do you mean you prefer to pass in individual requirements instead of a whole set? I can understand that. However, I really think we should make a clear separation between libraries, and applications. Otherwise, we may end up again with libraries in `all-packages.nix` and the trouble that that caused.
