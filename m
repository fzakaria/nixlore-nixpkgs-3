From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] otpgen: init at 97c7aa
Date: Sun, 17 May 2020 14:24:25 +0000
Message-ID: <87887.rc426267463@nixpkgs.nixlore.dev>
In-Reply-To: <87887.rc426265385@nixpkgs.nixlore.dev>
References: <87887@nixpkgs.nixlore.dev> <87887.rc426265385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87887#discussion_r426267463
X-GitHub-Login: jtojnar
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

I would assume OPTgen would want a pull request against their default branch.

This might help you to show them that `libcryptopp.pc` is the correct name:

https://github.com/weidai11/cryptopp/blob/b30600683178f613de9f72071d5d61bbb7ba0e0e/GNUmakefile#L1423-L1437
