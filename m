From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl: 2.9.5-4 -> 2.9.5-5
Date: Sat, 14 Apr 2018 14:54:39 +0000
Message-ID: <38936.rc181554430@nixpkgs.nixlore.dev>
In-Reply-To: <38936.rc181554221@nixpkgs.nixlore.dev>
References: <38936@nixpkgs.nixlore.dev> <38936.rc181554221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38936#discussion_r181554430
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/testssl/default.nix b/pkgs/applications/networking/testssl/default.nix
> @@ -12,21 +10,21 @@ in stdenv.mkDerivation rec {
> [...]
>    };
>  
>    patches = [ ./testssl.patch ];
>  
>    postPatch = ''
>      substituteInPlace testssl.sh                                               \
> -      --replace /bin/pwd                    ${pwdBinPath}                      \
> +      --replace /bin/pwd                    ${coreutils}/bin/pwd               \

It seems to be line 11404 and 11406 :p
