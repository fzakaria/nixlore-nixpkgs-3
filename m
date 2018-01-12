From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/release.nix: Refactoring for better multi-system support
Date: Fri, 12 Jan 2018 14:46:36 +0000
Message-ID: <33749.rc161239370@nixpkgs.nixlore.dev>
In-Reply-To: <33749.rc161020203@nixpkgs.nixlore.dev>
References: <33749@nixpkgs.nixlore.dev> <33749.rc161020203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33749#discussion_r161239370
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -13,6 +13,8 @@ let
>  
>    forAllSystems = genAttrs supportedSystems;
>  
> +  forSubsetOfSystems = systems: genAttrs (intersectLists supportedSystems systems);

I have no problem with you renaming them. Maybe something like `forAllSystems` and `forTheseSystems`?
