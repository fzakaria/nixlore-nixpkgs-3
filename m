From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] otpgen: init at 97c7aa
Date: Mon, 18 May 2020 16:33:00 +0000
Message-ID: <87887.rc426753902@nixpkgs.nixlore.dev>
In-Reply-To: <87887.rc426658256@nixpkgs.nixlore.dev>
References: <87887@nixpkgs.nixlore.dev> <87887.rc426658256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87887#discussion_r426753902
X-GitHub-Login: SCOTT-HAMILTON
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

Fixed here https://github.com/NixOS/nixpkgs/pull/87887/commits/6de88bc942dad407746fc6642b8ff3eb31077323
