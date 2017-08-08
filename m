From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencore-amr init at 0.1.5
Date: Tue, 08 Aug 2017 16:21:20 +0000
Message-ID: <28034.rc131961836@nixpkgs.nixlore.dev>
In-Reply-To: <28034.patch.c74d0d460f30@nixpkgs.nixlore.dev>
References: <28034@nixpkgs.nixlore.dev> <28034.patch.c74d0d460f30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28034#discussion_r131961836
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4682,6 +4682,8 @@ with pkgs;
>      openssl = null;
>    };
>  
> +  opencore-amr = callPackage ../development/libraries/libopencore { };
> +

You should move this to the other libraries in all-packages.nix and sort in it alphabetically. Search for `###` to find the `Development / Libraries` section.

Also you should call it either `libopencore` or `opencore-amr`. So either change the package path or change the attribute name. Probably changing the path makes more sense.
