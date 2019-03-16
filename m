From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] datovka, libisds: init at 4.12.0 and 0.10.8; added maintainer cptMikky
Date: Sat, 16 Mar 2019 02:55:41 +0000
Message-ID: <57031.rc266186638@nixpkgs.nixlore.dev>
In-Reply-To: <57031.rc266186544@nixpkgs.nixlore.dev>
References: <57031@nixpkgs.nixlore.dev> <57031.rc266186544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57031#discussion_r266186638
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libisds/default.nix b/pkgs/development/libraries/libisds/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    url = "http://xpisar.wz.cz/libisds/dist/${name}.tar.xz";
> +    sha256 = "1av6i7acqrsl054mm6hbz20qcnbmxmzbax942c31576f00vwcqbq";
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  buildInputs = [ expat gpgme libgcrypt ];
> +  propagatedBuildInputs = [ libxml2 ];

If that doesn't work, I expect the proper thing to do is use makeWrapper to make the library available where needed.
