From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wownero: init at 0.4.0.0
Date: Sun, 11 Nov 2018 06:45:12 +0000
Message-ID: <49138.rc232476055@nixpkgs.nixlore.dev>
In-Reply-To: <49138.rc232470722@nixpkgs.nixlore.dev>
References: <49138@nixpkgs.nixlore.dev> <49138.rc232470722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49138#discussion_r232476055
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/wownero.nix b/pkgs/applications/altcoins/wownero.nix
> @@ -0,0 +1,55 @@
> [...]
> +    "-DReadline_ROOT_DIR=${readline.dev}"
> +    "-DMANUAL_SUBMODULES=ON"
> +  ] ++ optional stdenv.isDarwin "-DBoost_USE_MULTITHREADED=OFF";
> +
> +  hardeningDisable = [ "fortify" ];
> +
> +  meta = {
> +    description = "Many coins, such privacy. Wow!";

I updated the description to use the first line of the long description, which happens to be the summary of it.
