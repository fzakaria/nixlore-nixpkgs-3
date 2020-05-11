From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Mon, 11 May 2020 01:07:51 +0000
Message-ID: <86376.rc422729876@nixpkgs.nixlore.dev>
In-Reply-To: <86376.rc422031565@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev> <86376.rc422031565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#discussion_r422729876
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/documize-community/default.nix b/pkgs/servers/documize-community/default.nix
> @@ -4,25 +4,30 @@ buildGoModule rec {
>    pname = "documize-community";
>    version = "3.7.0";
>  
> +  patches = [ ./vendor.patch ];

Their vendor folder was apparently hand modified + thus failed to build. Modifying like this made it build.
