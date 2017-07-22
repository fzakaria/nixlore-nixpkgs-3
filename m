From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Gnuradio: Enable Darwin Support
Date: Sat, 22 Jul 2017 11:48:54 +0000
Message-ID: <27344.rc128895496@nixpkgs.nixlore.dev>
In-Reply-To: <27344.patch.86d953ee39cf@nixpkgs.nixlore.dev>
References: <27344@nixpkgs.nixlore.dev> <27344.patch.86d953ee39cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27344#discussion_r128895496
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gnuradio/default.nix b/pkgs/applications/misc/gnuradio/default.nix
> @@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
>      for file in "$out"/bin/* "$out"/share/gnuradio/examples/*/*.py; do
>          wrapProgram "$file" \
>              --prefix PYTHONPATH : $PYTHONPATH:$(toPythonPath "$out") \
> -            --set MATPLOTLIBRC "$out/share/gnuradio"
> +            --set MATPLOTLIBRC "$out/share/gnuradio" ${stdenv.lib.optionalString stdenv.isDarwin " --set DYLD_FRAMEWORK_PATH /System/Library/Frameworks"}

Wrap this line?

```
--set MATPLOTLIBRC "$out/share/gnuradio" \
${stdenv.lib.optionalString stdenv.isDarwin ... }
```
