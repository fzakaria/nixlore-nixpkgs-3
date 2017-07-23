From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mailutils: 2.2 -> 3.2
Date: Sun, 23 Jul 2017 13:38:37 +0000
Message-ID: <27580.rc128919770@nixpkgs.nixlore.dev>
In-Reply-To: <27580.rc128918945@nixpkgs.nixlore.dev>
References: <27580@nixpkgs.nixlore.dev> <27580.rc128918945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27580#discussion_r128919770
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mailutils/default.nix b/pkgs/tools/networking/mailutils/default.nix
> @@ -1,36 +1,58 @@
> [...]
>  
> -  buildInputs =
> -   [ gettext gdbm libtool pam readline ncurses
> -     gnutls mysql.lib guile texinfo gnum4 sasl fribidi gss nettools ]
> -   ++ stdenv.lib.optional doCheck dejagnu;
> +  preCheck = ''
> +    # Add missing files.
> +    cp ${./readmsg-tests}/* readmsg/tests/

We could use repository snapshot which contains these files: http://git.savannah.gnu.org/cgit/mailutils.git/snapshot/mailutils-release-3.2.tar.gz
