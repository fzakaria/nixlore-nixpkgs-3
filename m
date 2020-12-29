From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] timg: init at 2020-04-09, tiv: init at 2020-04-09
Date: Tue, 29 Dec 2020 04:46:47 +0000
Message-ID: <85697.rc549566356@nixpkgs.nixlore.dev>
In-Reply-To: <85697.patch.f55c65a08da7@nixpkgs.nixlore.dev>
References: <85697@nixpkgs.nixlore.dev> <85697.patch.f55c65a08da7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85697#discussion_r549566356
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/timg/default.nix b/pkgs/tools/misc/timg/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = "4a300cfe9c159ffb5d357b41b3c69c57219da9e8";
> +    sha256 = "0vx4i1ibgc0rmjdb607qbdbwxz9m89vam3hgzz2kvji1zl4b90ns";
> +  };
> +
> +  nativeBuildInputs = with pkgs; [gnumake];
> +  buildInputs = with pkgs; [libwebp graphicsmagick];
> +
> +  phases = [ "unpackPhase" "buildPhase" "installPhase" ];

Do not overwrite phases.
