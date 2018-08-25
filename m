From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] extract_url: init at 1.6.2
Date: Sat, 25 Aug 2018 15:01:41 +0000
Message-ID: <45624.rc212800634@nixpkgs.nixlore.dev>
In-Reply-To: <45624.patch.c61b0c1fd494@nixpkgs.nixlore.dev>
References: <45624@nixpkgs.nixlore.dev> <45624.patch.c61b0c1fd494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45624#discussion_r212800634
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/extract_url/default.nix b/pkgs/applications/misc/extract_url/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  nativeBuildInputs = [ PodChecker makeWrapper ];
> +  propagatedBuildInputs = [ perl ] ++ perlDeps;
> +
> +  makeFlags = "prefix=$(out)";
> +
> +  postPatch = ''
> +    substituteInPlace Makefile --replace /usr/bin/install install

Would not adding `INSTALL=install` to `makeFlags` work? It seems to be defined here https://github.com/m3m0ryh0l3/extracturl/blob/422c3c26f7c50b09de6d53748c25d3c905b890d3/Makefile#L71
