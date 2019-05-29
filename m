From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: extraConfig, allowing extra git configuration.
Date: Wed, 29 May 2019 14:09:20 +0000
Message-ID: <49569.rc288586833@nixpkgs.nixlore.dev>
In-Reply-To: <49569.patch.7949fefba798@nixpkgs.nixlore.dev>
References: <49569@nixpkgs.nixlore.dev> <49569.patch.7949fefba798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49569#discussion_r288586833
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

~~This will break if `extraConfig` contains special characters like `"`. Perhaps a safer way is to write your string to a path in the store using `builtins.toFile` and then use "cat" to read that file instead of trying to "echo" the string.~~
