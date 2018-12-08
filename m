From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i2c-tools: 4.0 -> 4.1
Date: Sat, 08 Dec 2018 09:34:54 +0000
Message-ID: <51700.rc239999489@nixpkgs.nixlore.dev>
In-Reply-To: <51700.patch.d60806b90bef@nixpkgs.nixlore.dev>
References: <51700@nixpkgs.nixlore.dev> <51700.patch.d60806b90bef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51700#discussion_r239999489
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/i2c-tools/default.nix b/pkgs/os-specific/linux/i2c-tools/default.nix
> @@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    installPhase = ''
> -    make install prefix=$out
> +    make install PREFIX=$out

`makeFlags = [ "PREFIX=$(out)" ];` without overriding the install phase
