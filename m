From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upgrade kernel compiler to GCC 7.
Date: Mon, 29 Jan 2018 19:38:17 +0000
Message-ID: <34385.rc164540710@nixpkgs.nixlore.dev>
In-Reply-To: <34385.patch.f1ffaf589989@nixpkgs.nixlore.dev>
References: <34385@nixpkgs.nixlore.dev> <34385.patch.f1ffaf589989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34385#discussion_r164540710
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12970,10 +12970,12 @@ with pkgs;
>       for a specific kernel.  This function can then be called for
>       whatever kernel you're using. */
>  
> -  linuxPackagesFor = kernel: lib.makeExtensible (self: with self; {
> +  linuxPackagesFor = kernel: let stdenvKernelCc = overrideCC stdenv kernel.buildCc;

I haven't found a better way to express that other than with introducing a "let" here.
