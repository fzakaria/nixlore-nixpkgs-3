From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.webify: fix build
Date: Tue, 21 Apr 2020 09:16:57 +0000
Message-ID: <85662.rc412017389@nixpkgs.nixlore.dev>
In-Reply-To: <85662.rc412004454@nixpkgs.nixlore.dev>
References: <85662@nixpkgs.nixlore.dev> <85662.rc412004454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85662#discussion_r412017389
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1508,4 +1508,9 @@ self: super: {
>    # Test suite requires running a database server. Testing is done upstream.
>    hasql-pool = dontCheck super.hasql-pool;
>  
> +  webify = appendPatch super.webify (pkgs.fetchpatch {
> +    url = "https://github.com/ananthakumaran/webify/pull/27/commits/6d653e7bdc1ffda75ead46851b5db45e87cb2aa0.patch";
> +    sha256 = "sha256:0xbfhzhzg94b4r5qy5dg1c40liswwpqarrc2chcwgfbfnrmwkfc2";
> +  });

Done
