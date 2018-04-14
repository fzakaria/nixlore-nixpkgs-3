From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl: 2.9.5-4 -> 2.9.5-5
Date: Sat, 14 Apr 2018 14:51:38 +0000
Message-ID: <38936.rc181554349@nixpkgs.nixlore.dev>
In-Reply-To: <38936.rc181554221@nixpkgs.nixlore.dev>
References: <38936@nixpkgs.nixlore.dev> <38936.rc181554221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38936#discussion_r181554349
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

It's in there, when I do `grep 'bin/pwd' result/bin/testssl.sh` I get the following output:
```
          cwd="$(/nix/store/jy9knxp7nmw80jkf932axrs1b4p9k4hi-coreutils-8.29/bin/pwd)" || \
     if [[ "$openssl_location" =~ $(/nix/store/jy9knxp7nmw80jkf932axrs1b4p9k4hi-coreutils-8.29/bin/pwd)/bin ]]; then
```

On the patched one.
