From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] otpgen: init at 97c7aa
Date: Mon, 18 May 2020 16:32:48 +0000
Message-ID: <87887.rc426753785@nixpkgs.nixlore.dev>
In-Reply-To: <87887.rc426658256@nixpkgs.nixlore.dev>
References: <87887@nixpkgs.nixlore.dev> <87887.rc426658256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87887#discussion_r426753785
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/otpgen/default.nix b/pkgs/tools/security/otpgen/default.nix
> @@ -34,11 +35,18 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
>    nativeBuildInputs = [ cmake pkg-config ];
>  
> -  buildInputs = [ cryptopp qtbase ];
> +  buildInputs = [ cryptopp zlib qtbase ];
> +
> +  preConfigurePhases = [ "prePatch" ];

Yeah, almost every phase runs `pre` and `post` hook these days: https://nixos.org/nixpkgs/manual/#ssec-patch-phase
