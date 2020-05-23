From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add regenGoMod option
Date: Sat, 23 May 2020 09:09:25 +0000
Message-ID: <87855.rc429529613@nixpkgs.nixlore.dev>
In-Reply-To: <87855.rc426421387@nixpkgs.nixlore.dev>
References: <87855@nixpkgs.nixlore.dev> <87855.rc426421387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87855#discussion_r429529613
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

I don't understand how it can be reproducible when it only read the source code. What happens if a referenced package is updated after we added the checksum? Would it not than jump to a newer version and therefore break the old checksum?
