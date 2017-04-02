From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nomacs: init at 3.4
Date: Sun, 02 Apr 2017 23:51:14 +0000
Message-ID: <24580.rc109324054@nixpkgs.nixlore.dev>
In-Reply-To: <24580.patch.248b302a61ca@nixpkgs.nixlore.dev>
References: <24580@nixpkgs.nixlore.dev> <24580.patch.248b302a61ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24580#discussion_r109324054
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/nomacs/default.nix b/pkgs/applications/graphics/nomacs/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  sourceRoot = "nomacs-3.4/ImageLounge";
> +
> +  patches = [./fix-appdata-install.patch];
> +
> +  buildInputs = [cmake

Cmake pkgconfig and makeWrapper belong in nativeBuildInputs
