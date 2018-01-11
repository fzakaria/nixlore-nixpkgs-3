From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/release.nix: Refactoring for better multi-system support
Date: Thu, 11 Jan 2018 17:34:09 +0000
Message-ID: <33749.rc161023551@nixpkgs.nixlore.dev>
In-Reply-To: <33749.rc161020203@nixpkgs.nixlore.dev>
References: <33749@nixpkgs.nixlore.dev> <33749.rc161020203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33749#discussion_r161023551
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -13,6 +13,8 @@ let
>  
>    forAllSystems = genAttrs supportedSystems;
>  
> +  forSubsetOfSystems = systems: genAttrs (intersectLists supportedSystems systems);

Uff... There's apparently already an equivalent called `forAllSupportedSystems` in release-lib.nix, but nixos/release.nix is not importing release-lib.nix
