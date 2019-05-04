From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gweled: init at unstable-2018-02-15
Date: Sat, 04 May 2019 08:28:19 +0000
Message-ID: <60518.rc280974042@nixpkgs.nixlore.dev>
In-Reply-To: <60518.patch.b7cf07e45b17@nixpkgs.nixlore.dev>
References: <60518@nixpkgs.nixlore.dev> <60518.patch.b7cf07e45b17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60518#discussion_r280974042
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gweled/default.nix b/pkgs/games/gweled/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  buildInputs = [ gtk2 libmikmod librsvg hicolor-icon-theme libcanberra-gtk2 ];
> +
> +  configureFlags = [ "--disable-setgid" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Bejeweled clone game";
> +    homepage = https://gweled.org/;

Please use quotes around URLs. We might remove unquoted syntax: https://github.com/NixOS/rfcs/pull/45
