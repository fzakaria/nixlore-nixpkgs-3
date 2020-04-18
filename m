From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] haskellPackages: unbreak typerep-map, co-log and co-log-sys
Date: Sat, 18 Apr 2020 12:39:45 +0000
Message-ID: <85486.rc410692869@nixpkgs.nixlore.dev>
In-Reply-To: <85486@nixpkgs.nixlore.dev>
References: <85486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85486#discussion_r410692869
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1507,6 +1507,12 @@ self: super: {
>    # Fixed at head, but hasn't cut a release in awhile.
>    darcs = doJailbreak super.darcs;
>  
> +  # Test suits dependencies are outdated
> +  typerep-map = dontCheck super.typerep-map;
> +
> +  # Test suites are not implemented

What does this comment mean?
