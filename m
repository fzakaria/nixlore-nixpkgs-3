From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Mon, 11 May 2020 01:00:43 +0000
Message-ID: <86376.rc422728646@nixpkgs.nixlore.dev>
In-Reply-To: <86376.rc422024832@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev> <86376.rc422024832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#discussion_r422728646
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awsweeper/default.nix b/pkgs/tools/admin/awsweeper/default.nix
> @@ -4,19 +4,21 @@ buildGoModule rec {
>    pname = "awsweeper";
>    version = "0.7.0";
>  
> +  patches = [ ./gogenerate.patch ];

Too big for a gist, I'll just store it in a github repo.
