From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add regenGoMod option
Date: Mon, 18 May 2020 08:52:47 +0000
Message-ID: <87855.rc426468767@nixpkgs.nixlore.dev>
In-Reply-To: <87855.rc426421387@nixpkgs.nixlore.dev>
References: <87855@nixpkgs.nixlore.dev> <87855.rc426421387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87855#discussion_r426468767
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -20,6 +20,8 @@
>  , vendorSha256 ? null
>  # Whether to delete the vendor folder supplied with the source.
>  , deleteVendor ? false
> +# Lots of packages don't have a good go.mod file, this regenerates it and uses it for downloading & building.
> +, regenGoMod ? false

Is there any harm in running this by default?
