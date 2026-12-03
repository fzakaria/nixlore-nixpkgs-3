From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Thu, 03 Dec 2026 16:40:24 +0000
Message-ID: <513364.rc4788026663@nixpkgs.nixlore.dev>
In-Reply-To: <513364.rc4721767131@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.rc4721767131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r4788026663
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203164024.pI9EoL7fodOo2H0tdJRwnQpkTqheZPMFDuixVfEVdtY@z>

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

Good idea, done!
