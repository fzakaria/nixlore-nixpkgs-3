From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] haskellPackages: unbreak typerep-map, co-log and co-log-sys
Date: Sat, 18 Apr 2020 14:35:49 +0000
Message-ID: <85486.rc410705736@nixpkgs.nixlore.dev>
In-Reply-To: <85486@nixpkgs.nixlore.dev>
References: <85486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85486#discussion_r410705736
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1507,6 +1507,12 @@ self: super: {
>    # Fixed at head, but hasn't cut a release in awhile.
>    darcs = doJailbreak super.darcs;
>  
> +  # Test suite's dependencies (QuickCheck etc.) are outdated
> +  typerep-map = dontCheck super.typerep-map;
> +
> +  # Test suite is broken (uses IO while enables NoImplicitPrelude at the same time)

Could you report this problem upstream, and then link to it in this comment here in the code?

We'd like to easily be able to know when we can remove these types of overrides.
