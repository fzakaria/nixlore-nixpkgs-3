From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upgrade kernel compiler to GCC 7.
Date: Thu, 01 Feb 2018 08:24:49 +0000
Message-ID: <34385.rc165284587@nixpkgs.nixlore.dev>
In-Reply-To: <34385.patch.f1ffaf589989@nixpkgs.nixlore.dev>
References: <34385@nixpkgs.nixlore.dev> <34385.patch.f1ffaf589989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34385#discussion_r165284587
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12974,6 +12974,7 @@ with pkgs;
>      callPackage = newScope self;
>  
>      inherit kernel;
> +    stdenv = overrideCC pkgs.stdenv kernel.buildCc;

@aszlig: I switched to the form you suggested. I also squashed commit 1+2 together as commit 2 became trivial.
