From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redeclipse: init at 1.6.0
Date: Tue, 07 May 2019 02:33:10 +0000
Message-ID: <60952.rc281441738@nixpkgs.nixlore.dev>
In-Reply-To: <60952.patch.c9ef9499a47d@nixpkgs.nixlore.dev>
References: <60952@nixpkgs.nixlore.dev> <60952.patch.c9ef9499a47d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60952#discussion_r281441738
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/redeclipse/default.nix b/pkgs/games/redeclipse/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  };
> +
> +  buildInputs = [
> +    curl ed pkgconfig libX11 zlib
> +    SDL2 SDL2_image SDL2_mixer
> +  ];
> +
> +  makeFlags = [ "-C src/" "prefix=$(out)" ];

It does not matter at the moment but we might be more strict in the future.

```suggestion
  makeFlags = [ "-C" "src/" "prefix=$(out)" ];
```
