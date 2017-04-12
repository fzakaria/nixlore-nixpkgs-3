From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: use pkgsi686Linux for pkgs_i686
Date: Wed, 12 Apr 2017 00:56:15 +0000
Message-ID: <24772.rc111046504@nixpkgs.nixlore.dev>
In-Reply-To: <24772.rc110924339@nixpkgs.nixlore.dev>
References: <24772@nixpkgs.nixlore.dev> <24772.rc110924339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24772#discussion_r111046504
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25,9 +25,18 @@ with pkgs;
> [...]
>  
>    # Used by wine, firefox with debugging version of Flash, ...
> -  pkgsi686Linux = forceSystem "i686-linux" "i386";
> +  pkgs-i686 =
> +    if system == "x86_64-linux" then
> +      forceSystem "i686-linux" "i386"
> +    else
> +      self;

I've left `i686-linux` to point at itself, and made it throw otherwise.
