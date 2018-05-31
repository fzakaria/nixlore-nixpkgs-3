From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.tensorflow: wheel version
Date: Thu, 31 May 2018 07:21:19 +0000
Message-ID: <41259.rc192008608@nixpkgs.nixlore.dev>
In-Reply-To: <41259.rc191804843@nixpkgs.nixlore.dev>
References: <41259@nixpkgs.nixlore.dev> <41259.rc191804843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41259#discussion_r192008608
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
> @@ -38,14 +75,33 @@ buildPythonPackage rec {
> [...]
> +      else
> +        [ stdenv.cc.cc.lib zlib ]
> +      );
> +  in
> +  ''
> +    rrPath="$out/${python.sitePackages}/tensorflow/:${rpath}"
> +    internalLibPath="$out/${python.sitePackages}/tensorflow/python/_pywrap_tensorflow_internal.so"
> +    find $out -name '*.so' -exec patchelf --set-rpath "$rrPath" {} \;

patchelf is also linux only so the whole find commands needs to be made conditional.
