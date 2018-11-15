From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shorewall: init at 5.2.3.3
Date: Thu, 15 Nov 2018 23:39:40 +0000
Message-ID: <46131.rc234048146@nixpkgs.nixlore.dev>
In-Reply-To: <46131.patch.56a73dfb35f5@nixpkgs.nixlore.dev>
References: <46131@nixpkgs.nixlore.dev> <46131.patch.56a73dfb35f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46131#discussion_r234048146
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5164,6 +5164,20 @@ with pkgs;
> [...]
>    shocco = callPackage ../tools/text/shocco { };
>  
> +  shorewall-core = callPackage ../tools/networking/shorewall-core { };
> +
> +  shorewall = callPackage ../tools/networking/shorewall {
> +    # For the `logger' command, we can use either `utillinux' or
> +    # GNU Inetutils.  The latter is more portable.
> +    logger = if stdenv.isLinux then utillinux else inetutils;

Since this package depends on iptables it will not run on any other platform.
