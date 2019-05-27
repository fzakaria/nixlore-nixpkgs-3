From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abbaye-des-morts: init at 2.0.1
Date: Mon, 27 May 2019 18:52:53 +0000
Message-ID: <62124.rc287864222@nixpkgs.nixlore.dev>
In-Reply-To: <62124.patch.741f2d729a32@nixpkgs.nixlore.dev>
References: <62124@nixpkgs.nixlore.dev> <62124.patch.741f2d729a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62124#discussion_r287864222
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/abbaye-des-morts/default.nix b/pkgs/games/abbaye-des-morts/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  makeFlags = [ "PREFIX=$(out)" "DESTDIR=" ];
> +
> +  preInstall = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/share/applications
> +  '';
> +
> +  meta = with stdenv.lib; {

meta.maintainers is missing
