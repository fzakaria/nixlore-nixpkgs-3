From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] extract_url: init at 1.6.2
Date: Sat, 25 Aug 2018 15:02:09 +0000
Message-ID: <45624.rc212800638@nixpkgs.nixlore.dev>
In-Reply-To: <45624.patch.c61b0c1fd494@nixpkgs.nixlore.dev>
References: <45624@nixpkgs.nixlore.dev> <45624.patch.c61b0c1fd494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45624#discussion_r212800638
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/extract_url/default.nix b/pkgs/applications/misc/extract_url/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    ++ lib.optional uriFindSupport URIFind;
> +
> +in stdenv.mkDerivation rec {
> +  name = "extract_url-${version}";
> +  version = "1.6.2";
> +
> +  nativeBuildInputs = [ PodChecker makeWrapper ];
> +  propagatedBuildInputs = [ perl ] ++ perlDeps;

Why propagate these?
