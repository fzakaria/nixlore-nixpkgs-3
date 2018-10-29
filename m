From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dydisnix: init at unstable
Date: Mon, 29 Oct 2018 15:39:28 +0000
Message-ID: <49366.rc228980370@nixpkgs.nixlore.dev>
In-Reply-To: <49366.patch.7ceda4b39a78@nixpkgs.nixlore.dev>
References: <49366@nixpkgs.nixlore.dev> <49366.patch.7ceda4b39a78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49366#discussion_r228980370
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/disnix/dydisnix/default.nix b/pkgs/tools/package-management/disnix/dydisnix/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  nativeBuildInputs = [ pkgconfig autoconf automake libtool ];
> +  buildInputs = [ glib libxml2 libxslt getopt nixUnstable disnix ];
> +  preConfigure = ''
> +    ./bootstrap
> +  '';
> +
> +  meta = {
> +    description = "A toolset enabling self-adaptive redeployment on top of Disnix";

Maybe add a `longDescription` mentioning that this is experimental software and should not be used in production.
