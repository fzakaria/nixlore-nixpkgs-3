From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Fri, 27 Nov 2026 16:37:41 +0000
Message-ID: <513364.rc4721767131@nixpkgs.nixlore.dev>
In-Reply-To: <513364.patch.d48a01a23cd1@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.patch.d48a01a23cd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r4721767131
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127163741.0HET96XwnJ7Asol3K9LItlEuol2ia4ls8-FNjNPrvrg@z>

> diff --git a/pkgs/by-name/me/mesaflash/package.nix b/pkgs/by-name/me/mesaflash/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +  buildInputs = [
> +    libmd
> +    pciutils
> +  ];
> +
> +  # the makefile uses `-o0`, which doesn't work with fortify hardening
> +  hardeningDisable = [ "fortify" ];

Can we set CFLAGS instead? This way we also avoid `-Werror`, which is also undesirable in a package
