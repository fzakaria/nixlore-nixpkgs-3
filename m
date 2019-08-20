From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postman: 7.0.7 -> 7.6.0
Date: Tue, 20 Aug 2019 21:28:36 +0000
Message-ID: <67115.rc315911995@nixpkgs.nixlore.dev>
In-Reply-To: <67115.patch.e4c243d6a0cc@nixpkgs.nixlore.dev>
References: <67115@nixpkgs.nixlore.dev> <67115.patch.e4c243d6a0cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67115#discussion_r315911995
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
> @@ -43,55 +81,21 @@ stdenv.mkDerivation rec {
> [...]
> -    wrapProgram $out/share/postman/Postman --prefix LD_LIBRARY_PATH : ${libPath}
> +    for file in $(find . -type f \( -name \*.node -o -name _Postman -o -name \*.so\* \) ); do
> +      patchelf --set-rpath ${libPath}:$out/share/postman $file || true
> +    done
> +    popd
>    '';
>  
>    meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
