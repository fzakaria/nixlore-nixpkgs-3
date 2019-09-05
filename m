From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postman: 7.0.7 -> 7.6.0
Date: Thu, 05 Sep 2019 00:00:41 +0000
Message-ID: <67115.rc321025968@nixpkgs.nixlore.dev>
In-Reply-To: <67115.patch.e4c243d6a0cc@nixpkgs.nixlore.dev>
References: <67115@nixpkgs.nixlore.dev> <67115.patch.e4c243d6a0cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67115#discussion_r321025968
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
> @@ -43,55 +48,52 @@ stdenv.mkDerivation rec {
> [...]
> -    patchelf --set-rpath "${libPath}" $out/share/postman/libnode.so
> -    patchelf --set-rpath "${libPath}" $out/share/postman/libffmpeg.so
> -
> -    wrapProgram $out/share/postman/Postman --prefix LD_LIBRARY_PATH : ${libPath}
> +    pushd $out/share/postman
> +    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" _Postman
> +    for file in $(find . -type f \( -name \*.node -o -name _Postman -o -name \*.so\* \) ); do
> +      ORIGIN=$(patchelf --print-rpath $file); patchelf --set-rpath "${libPath}:$ORIGIN" $file || true

a lot going on in one line
```suggestion
      ORIGIN=$(patchelf --print-rpath $file)
      patchelf --set-rpath "${libPath}:$ORIGIN" $file || true
```
