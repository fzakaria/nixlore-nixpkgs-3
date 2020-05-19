From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add regenGoMod option
Date: Tue, 19 May 2020 13:38:13 +0000
Message-ID: <87855.rc427308725@nixpkgs.nixlore.dev>
In-Reply-To: <87855.rc426421387@nixpkgs.nixlore.dev>
References: <87855@nixpkgs.nixlore.dev> <87855.rc426421387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87855#discussion_r427308725
X-GitHub-Login: maralorn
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

It might obfuscate the fact, that the `go.mod` should be reported to upstream. On the other hand this put‘s an additional burden on to nixpkgs packagers. So I opt for making it the default.

What I don‘t know is if that might trigger vendor hashes to change on modules that use the module. Someone with more insight into go could perhaps tell, if it is possible to have two different valid `go.mod` files.
