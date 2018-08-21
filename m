From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmdk: init at 1.4.1
Date: Tue, 21 Aug 2018 08:05:38 +0000
Message-ID: <45381.rc211512911@nixpkgs.nixlore.dev>
In-Reply-To: <45381.patch.95c81c4ebe22@nixpkgs.nixlore.dev>
References: <45381@nixpkgs.nixlore.dev> <45381.patch.95c81c4ebe22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45381#discussion_r211512911
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pmdk/default.nix b/pkgs/development/libraries/pmdk/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +           '';
> +
> +       meta = {
> +            description = "Persistent memory programming";
> +            homepage = https://pmem.io/pmdk;
> +            license = licenses.bsd3;
> +            platforms = platforms.unix;
> +            maintainers = [ maintainers.barakb ];

All of these live in `stdenv.lib`: `stdenv.lib.licenses.bsd3`, `stdenv.lib.platforms.unix`, `stdenv.lib.maintainers.barakb`
