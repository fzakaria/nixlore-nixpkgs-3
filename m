From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fbthrift: init at 2019.06.10.00
Date: Thu, 10 Jun 2021 19:06:23 +0000
Message-ID: <63097.rc649450431@nixpkgs.nixlore.dev>
In-Reply-To: <63097.patch.d9b030c25d74@nixpkgs.nixlore.dev>
References: <63097@nixpkgs.nixlore.dev> <63097.patch.d9b030c25d74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63097#discussion_r649450431
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
> @@ -13,6 +13,11 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ];
>  
> +  postInstall = ''
> +      substituteInPlace $out/lib/cmake/fmt/fmt-targets.cmake \
> +          --replace "\''${_IMPORT_PREFIX}/include" "$dev/include"

```suggestion
    substituteInPlace $out/lib/cmake/fmt/fmt-targets.cmake \
      --replace "\''${_IMPORT_PREFIX}/include" "$dev/include"
```
