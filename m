From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gettext: refactor and split in multiple packages
Date: Fri, 07 Feb 2020 09:13:57 +0000
Message-ID: <79171.rc376285225@nixpkgs.nixlore.dev>
In-Reply-To: <79171.rc375998625@nixpkgs.nixlore.dev>
References: <79171@nixpkgs.nixlore.dev> <79171.rc375998625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79171#discussion_r376285225
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gettext-tools/default.nix b/pkgs/development/tools/gettext-tools/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  '' + lib.optionalString stdenv.hostPlatform.isCygwin ''
> +    sed -i -e "s/\(cldr_plurals_LDADD = \)/\\1..\/gnulib-lib\/libxml_rpl.la /" src/Makefile.in
> +    sed -i -e "s/\(libgettextsrc_la_LDFLAGS = \)/\\1..\/gnulib-lib\/libxml_rpl.la /" src/Makefile.in
> +  '';
> +
> +  nativeBuildInputs = [
> +    xz
> +    xz.bin

Yes it should. And `xz` is in stdenv so I should be able to drop this explicit dependency completely (both in gettext-runtime and gettext-tools). I am rebuilding in order to make sure nothing gets broken.
