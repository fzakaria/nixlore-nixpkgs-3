From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdimgtools,perlPackages.DataHexdumper: init at 0.3, init at 3.001
Date: Wed, 27 Feb 2019 01:13:04 +0000
Message-ID: <55615.rc260557791@nixpkgs.nixlore.dev>
In-Reply-To: <55615.patch.fdca55e6fe9c@nixpkgs.nixlore.dev>
References: <55615@nixpkgs.nixlore.dev> <55615.patch.fdca55e6fe9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55615#discussion_r260557791
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/cdimgtools/default.nix b/pkgs/tools/cd-dvd/cdimgtools/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    sha256 = "1hxg3glxj26fh9xnv184sfdc2wi4cnzvn7chz47wcqdsd0d5fn8w";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook makeWrapper asciidoc perlPackages.PodPerldoc xmlto sourceHighlight docbook_xsl docbook_xml_dtd_45 ];
> +
> +  buildInputs = [ perl perlPackages.StringEscape perlPackages.DataHexdumper libdvdcss libdvdread ];
> +
> +  patches = [ ./nrgtool_fix_my.patch ./removed_dvdcss_interface_2.patch];

Please add a comment explaining these patches.

Also we prefer, though it won't block a merge, if these patches could be upstreamed somehow.
