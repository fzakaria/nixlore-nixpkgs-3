From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Initial VDR integration
Date: Fri, 21 Dec 2018 13:11:40 +0000
Message-ID: <32050.rc243577045@nixpkgs.nixlore.dev>
In-Reply-To: <32050.patch.56f12a4b7096@nixpkgs.nixlore.dev>
References: <32050@nixpkgs.nixlore.dev> <32050.patch.56f12a4b7096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32050#discussion_r243577045
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vdr/default.nix b/pkgs/applications/video/vdr/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +      sha256 = "1klcgy9kr7n6z8d2c77j63bl8hvhx5qnqppg73f77004hzz4kbwk";
> +    };
> +
> +    enableParallelBuilding = true;
> +
> +    postPatch = "substituteInPlace Makefile --replace libsystemd-daemon libsystemd";
> +
> +    buildInputs = [ fontconfig libjpeg libcap freetype perl ]

If perl is not linked at runtime or used in runtime scripts, it should be also in nativeBuildInputs.
