From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] otpgen: init at 97c7aa
Date: Sun, 17 May 2020 15:24:30 +0000
Message-ID: <87887.rc426273484@nixpkgs.nixlore.dev>
In-Reply-To: <87887.rc426265385@nixpkgs.nixlore.dev>
References: <87887@nixpkgs.nixlore.dev> <87887.rc426265385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87887#discussion_r426273484
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/otpgen/default.nix b/pkgs/tools/security/otpgen/default.nix
> @@ -22,7 +22,14 @@ stdenv.mkDerivation rec {
> [...]
> +  # patches: 
> +  #    - core-cmake-libcrypto++:
> +  #       Fix on ./Source/Core/CMakeLists.txt, replacing libcrypto++ with 
> +  #         libcryptopp.
> +  #    - cmakelists-rpath;
> +  #       Fix on ./CMakeLists.txt, removing unrecognized -rpath option.
> +
> +  patches = [ ./core-cmake-libcrypto++.patch ./cmakelists-rpath.patch ];

OTPGen PR for -rpath patch is here https://github.com/magiruuvelvet/OTPGen/pull/2.
PR for libcryptopp is here https://github.com/magiruuvelvet/OTPGen/pull/3.

Thanks for them (;
