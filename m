From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.bcc: make it useable as a python library
Date: Tue, 29 May 2018 14:14:24 +0000
Message-ID: <40426.rc191440350@nixpkgs.nixlore.dev>
In-Reply-To: <40426.patch.c52dff6d8413@nixpkgs.nixlore.dev>
References: <40426@nixpkgs.nixlore.dev> <40426.patch.c52dff6d8413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40426#discussion_r191440350
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bcc/default.nix b/pkgs/os-specific/linux/bcc/default.nix
> @@ -26,18 +28,31 @@ stdenv.mkDerivation rec {
> [...]
> +    "-DENABLE_USDT=ON"
> +    "-DENABLE_CPP_API=ON"
> +  ];
> +
> +  postPatch = ''
> +    substituteAll ${./libbcc-path.patch} ./libbcc-path.patch
> +    patch -p1 < libbcc-path.patch
> +  '';

I find the https://github.com/NixOS/nixpkgs/pull/41196/files#diff-c74e966bd35a02adf1e310fbcf2c8dd5R36 easier to maintain/read/understand.
