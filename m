From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/graphite: fix + cleanups
Date: Fri, 20 Mar 2020 17:50:15 +0000
Message-ID: <83005.rc395799038@nixpkgs.nixlore.dev>
In-Reply-To: <83005.rc395778963@nixpkgs.nixlore.dev>
References: <83005@nixpkgs.nixlore.dev> <83005.rc395778963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83005#discussion_r395799038
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/graphite.nix b/nixos/tests/graphite.nix
> @@ -31,16 +35,17 @@ import ./make-test-python.nix ({ pkgs, ... } :
>      one.wait_for_unit("default.target")
>      one.wait_for_unit("graphiteWeb.service")
>      one.wait_for_unit("graphiteApi.service")
> -    one.wait_for_unit("graphitePager.service")
>      one.wait_for_unit("graphite-beacon.service")
>      one.wait_for_unit("carbonCache.service")
> -    one.wait_for_unit("seyren.service")
> +    # one.wait_for_unit("seyren.service")

seyren integration is not broken, it « just » indirectly depends on a un-secure version of openssl. I kept the line to make it easier to re-enable it, but I have no problem dropping this line.
