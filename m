From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Fri, 08 May 2020 08:54:58 +0000
Message-ID: <86376.rc422028474@nixpkgs.nixlore.dev>
In-Reply-To: <86376.rc422024832@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev> <86376.rc422024832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#discussion_r422028474
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awsweeper/default.nix b/pkgs/tools/admin/awsweeper/default.nix
> @@ -4,19 +4,21 @@ buildGoModule rec {
>    pname = "awsweeper";
>    version = "0.7.0";
>  
> +  patches = [ ./gogenerate.patch ];

Is it possible to add this to a gist?
