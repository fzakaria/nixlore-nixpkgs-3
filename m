From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl: 2.9.5-4 -> 2.9.5-5
Date: Sat, 14 Apr 2018 15:23:42 +0000
Message-ID: <38936.rc181555152@nixpkgs.nixlore.dev>
In-Reply-To: <38936.rc181554221@nixpkgs.nixlore.dev>
References: <38936@nixpkgs.nixlore.dev> <38936.rc181554221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38936#discussion_r181555152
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

I'm not sure if that's generally agreed upon, but I think this should run fine in `nix-shell --pure -p testssl`.
However, I get
```
/nix/store/mjswi7v7il7afrjpr8rf7sl42nasijgb-testssl.sh-2.9.5-5/bin/testssl.sh: line 121: hostname: command not found
Fatal error: Neither "dig", "host", "drill" or "nslookup" is present
```
