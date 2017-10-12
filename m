From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add postgis 2.4.0
Date: Thu, 12 Oct 2017 11:02:15 +0000
Message-ID: <30321.rc144256345@nixpkgs.nixlore.dev>
In-Reply-To: <30321.patch.8dcaa5b31316@nixpkgs.nixlore.dev>
References: <30321@nixpkgs.nixlore.dev> <30321.patch.8dcaa5b31316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30321#discussion_r144256345
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgis.nix b/nixos/tests/postgis.nix
> @@ -9,15 +9,15 @@ import ./make-test.nix ({ pkgs, ...} : {
> [...]
> -          CREATE ROLE postgres WITH superuser login createdb;
> -          '';
> -          };
> +            extraPlugins = [ (pkgs.postgis.override { postgresql = mypg; }).v_2_4_0 ];
> +            #initialScript =  pkgs.writeText "postgresql-init.sql"
> +            #''
> +            #CREATE ROLE postgres WITH superuser login createdb;
> +            #'';

I think those lines can be completly removed singe they are not necessary anymore.
