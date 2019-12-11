From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove mbedtls_1_3, alienfx, coprthr, firestr
Date: Wed, 11 Dec 2019 03:31:23 +0000
Message-ID: <75310.rc356388852@nixpkgs.nixlore.dev>
In-Reply-To: <75310.patch.35b21d1988f2@nixpkgs.nixlore.dev>
References: <75310@nixpkgs.nixlore.dev> <75310.patch.35b21d1988f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75310#discussion_r356388852
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -219,6 +222,7 @@ mapAliases ({
>    man_db = man-db; # added 2016-05
>    manpages = man-pages; # added 2015-12-06
>    mariadb-client = hiPrio mariadb.client; #added 2019.07.28
> +  mbedtls_1_3 = throw "End of life, see https://tls.mbed.org/kb/how-to/upgrade-2.0"; # added 2019-12-08

Can you add `mbedtls_1_3 is end of life, ...`.
I've noticed it's frequently not apparent when you encounter the throw what attr it is.
