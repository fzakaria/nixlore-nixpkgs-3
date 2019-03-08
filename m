From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xteddy: init at 2.2
Date: Fri, 08 Mar 2019 12:17:27 +0000
Message-ID: <57057.rc263758369@nixpkgs.nixlore.dev>
In-Reply-To: <57057.patch.db92e8e689e8@nixpkgs.nixlore.dev>
References: <57057@nixpkgs.nixlore.dev> <57057.patch.db92e8e689e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57057#discussion_r263758369
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xteddy/default.nix b/pkgs/applications/misc/xteddy/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchzip {
> +    url = "https://deb.debian.org/debian/pool/main/x/xteddy/xteddy_${version}.orig.tar.gz";
> +    sha256 = "0sap4fqvs0888ymf5ga10p3n7n5kr35j38kfsfd7nj0xm4hmcma3";
> +  };
> +  nativeBuildInputs = [ pkg-config makeWrapper ];
> +  buildInputs = [ imlib2 xorg.libX11 xorg.libXext ];
> +  makeFlags = [ "LIBS=-lXext" ];
> +  preBuild = ''

I would change it to `postPatch` since we are actually patching the sources here
