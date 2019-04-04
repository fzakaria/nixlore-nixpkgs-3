From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] migrate: init at 3.7.2
Date: Thu, 04 Apr 2019 16:09:06 +0000
Message-ID: <58931.rc272255470@nixpkgs.nixlore.dev>
In-Reply-To: <58931.patch.0b03f44c2f1e@nixpkgs.nixlore.dev>
References: <58931@nixpkgs.nixlore.dev> <58931.patch.0b03f44c2f1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58931#discussion_r272255470
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/migrate/default.nix b/pkgs/applications/science/biology/migrate/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://peterbeerli.com/migrate-html5/download_version3/${pname}-${version}.src.tar.gz";
> +    sha256 = "0mb8b0jrjb83bp2f6if2gdwz5f0nbysc1vchn5bfa4jhxfgscr53";
> +  };
> +
> +  buildInputs = [ zlib glibc openmpi ];
> +  nativeBuildInputs = [ gcc ];

This is unnecessary on linux at least. If this program cannot be compiled with clang, use gccStdenv instead of stdenv.
