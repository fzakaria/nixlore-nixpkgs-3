From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.tensorflow: wheel version
Date: Wed, 30 May 2018 15:04:28 +0000
Message-ID: <41259.rc191804843@nixpkgs.nixlore.dev>
In-Reply-To: <41259.patch.82540b5e1a1c@nixpkgs.nixlore.dev>
References: <41259@nixpkgs.nixlore.dev> <41259.patch.82540b5e1a1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41259#discussion_r191804843
X-GitHub-Login: FRidh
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

`.so` is linux only, so use `.${stdenv.hostPlatform.extensions.sharedLibrary}`
