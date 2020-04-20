From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] PHP maintainer team
Date: Mon, 20 Apr 2020 07:28:31 +0000
Message-ID: <85575.rc411154522@nixpkgs.nixlore.dev>
In-Reply-To: <85575.patch.4a2c4f9e03e1@nixpkgs.nixlore.dev>
References: <85575@nixpkgs.nixlore.dev> <85575.patch.4a2c4f9e03e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85575#discussion_r411154522
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -486,6 +501,8 @@ in
>  
>        nativeBuildInputs = [ pkgs.pkgconfig ];
>        buildInputs = with pkgs; [ cyrus_sasl zlib ];
> +
> +      meta.maintainers = pkgs.lib.teams.php.members;

It should be possible to remove `pkgs` from all of these, since `lib` is already in scope.
