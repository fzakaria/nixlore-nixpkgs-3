From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edk2: Support build on macOS
Date: Sat, 02 May 2020 11:33:13 +0000
Message-ID: <85603.rc418947460@nixpkgs.nixlore.dev>
In-Reply-To: <85603.patch.faf984d12de0@nixpkgs.nixlore.dev>
References: <85603@nixpkgs.nixlore.dev> <85603.patch.faf984d12de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85603#discussion_r418947460
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -38,15 +63,15 @@ edk2 = stdenv.mkDerivation {
>  
>    enableParallelBuilding = true;
>  
> -  meta = with stdenv.lib; {
> +  meta = with lib; {
>      description = "Intel EFI development kit";
>      homepage = https://sourceforge.net/projects/edk2/;

Please put the URL in the `homepage` field into quotes (RFC45).
