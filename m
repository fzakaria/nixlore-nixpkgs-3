From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make netcat-openbsd the default netcat
Date: Sun, 30 Oct 2016 09:37:56 +0000
Message-ID: <19982.rc85656219@nixpkgs.nixlore.dev>
In-Reply-To: <19982.rc85656010@nixpkgs.nixlore.dev>
References: <19982@nixpkgs.nixlore.dev> <19982.rc85656010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19982#discussion_r85656219
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2795,7 +2795,9 @@ in
>  
>    netboot = callPackage ../tools/networking/netboot {};
>  
> -  netcat = callPackage ../tools/networking/netcat { };
> +  netcat = netcat-openbsd;
> +
> +  netcat-gnu = callPackage ../tools/networking/gnu-netcat { };

Fixed
