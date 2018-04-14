From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl: 2.9.5-4 -> 2.9.5-5
Date: Sat, 14 Apr 2018 15:12:17 +0000
Message-ID: <38936.rc181554916@nixpkgs.nixlore.dev>
In-Reply-To: <38936.rc181554221@nixpkgs.nixlore.dev>
References: <38936@nixpkgs.nixlore.dev> <38936.rc181554221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38936#discussion_r181554916
X-GitHub-Login: dotlambda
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

And what about `printf`, `basename`, `kill`, ...? I think in this case a wrapper is definitely the simplest solution.
