From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcstar: init at 1.7.2 + perl package dependencies
Date: Mon, 23 Mar 2020 19:55:05 +0000
Message-ID: <83021.rc396719152@nixpkgs.nixlore.dev>
In-Reply-To: <83021.patch.e672a6511276@nixpkgs.nixlore.dev>
References: <83021@nixpkgs.nixlore.dev> <83021.patch.e672a6511276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83021#discussion_r396719152
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -13613,6 +13664,21 @@ let
> [...]
> +  NetFreeDB = buildPerlPackage {
> +    pname = "Net-FreeDB";
> +    version = "0.10";
> +    src = fetchurl {
> +      url = mirror://cpan/authors/id/D/DS/DSHULTZ/Net-FreeDB-0.10.tar.gz;
> +      sha256 = "11dfi14qnzsnmr71cygir85zfj15n08b7d5g0i4cj5pb70if2hzp";
> +    };
> +    doCheck = false;

When you leave `doCheck = false` can you leave a comment of what does not work ?
