From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kcov: 34 -> 35
Date: Fri, 27 Apr 2018 22:35:51 +0000
Message-ID: <39624.rc184821533@nixpkgs.nixlore.dev>
In-Reply-To: <39624.rc184818306@nixpkgs.nixlore.dev>
References: <39624@nixpkgs.nixlore.dev> <39624.rc184818306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39624#discussion_r184821533
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/kcov/default.nix b/pkgs/development/tools/analysis/kcov/default.nix
> @@ -2,20 +2,22 @@
> [...]
>    };
>  
>    preConfigure = "patchShebangs src/bin-to-c-source.py";
>    nativeBuildInputs = [ cmake pkgconfig ];
>  
>    buildInputs = [ zlib curl elfutils python libiberty libopcodes ];
>  
> +  patches = [ ./aarch64_nt_prstatus.patch ];

Just opened https://github.com/SimonKagstrom/kcov/pull/243 :)
