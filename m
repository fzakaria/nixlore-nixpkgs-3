From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plplot: init at 5.15.0
Date: Fri, 06 Dec 2019 18:56:07 +0000
Message-ID: <74989.rc354981478@nixpkgs.nixlore.dev>
In-Reply-To: <74989.patch.e85fe01325f5@nixpkgs.nixlore.dev>
References: <74989@nixpkgs.nixlore.dev> <74989.patch.e85fe01325f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74989#discussion_r354981478
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/plplot/default.nix b/pkgs/development/libraries/plplot/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  cmakeFlags = [ "-DCMAKE_SKIP_BUILD_RPATH=OFF" "-DBUILD_TEST=ON" ];
> +
> +  doCheck = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "Cross-platform scientific graphics plotting library";
> +    homepage    = "https://${pname}.org";

```suggestion
    homepage    = "https://plplot.org";
```
