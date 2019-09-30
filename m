From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] berglas: init at 0.2.0
Date: Mon, 30 Sep 2019 10:00:54 +0000
Message-ID: <70045.rc329499168@nixpkgs.nixlore.dev>
In-Reply-To: <70045.patch.dbda0f2052ca@nixpkgs.nixlore.dev>
References: <70045@nixpkgs.nixlore.dev> <70045.patch.dbda0f2052ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70045#discussion_r329499168
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15475,11 +15477,11 @@ in
>    bridge-utils = callPackage ../os-specific/linux/bridge-utils { };
>  
>    busybox = callPackage ../os-specific/linux/busybox { };
> -  busybox-sandbox-shell = callPackage ../os-specific/linux/busybox/sandbox-shell.nix { 
> +  busybox-sandbox-shell = callPackage ../os-specific/linux/busybox/sandbox-shell.nix {

Would you mind splitting the whitespace changes out into a second commit? It is just in case people (in the future) might be confused why a new package touched `busybox`. It might save someone 15min of time wasted due to confusion.
