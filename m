From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: extraConfig, allowing extra git configuration.
Date: Wed, 29 May 2019 14:28:41 +0000
Message-ID: <49569.rc288597003@nixpkgs.nixlore.dev>
In-Reply-To: <49569.rc288586833@nixpkgs.nixlore.dev>
References: <49569@nixpkgs.nixlore.dev> <49569.rc288586833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49569#discussion_r288597003
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -207,6 +207,9 @@ clone(){
>      # Initialize the repository.
>      init_remote "$url"
>  
> +    # Append extra config.
> +    echo "${extraConfig}" >> .git/config

Scratch that. This is not inside nix, but just in the shell. You need to drop the curly braces as they are not used in our shell scripts.
