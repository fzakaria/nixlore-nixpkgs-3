From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-media-driver: init at 18.3.0
Date: Sat, 08 Dec 2018 13:06:30 +0000
Message-ID: <51410.rc240004431@nixpkgs.nixlore.dev>
In-Reply-To: <51410.patch.e48b9b5d0e52@nixpkgs.nixlore.dev>
References: <51410@nixpkgs.nixlore.dev> <51410.patch.e48b9b5d0e52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51410#discussion_r240004431
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/intel-media-driver/default.nix b/pkgs/development/libraries/intel-media-driver/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +
> +  buildInputs = [ libva libpciaccess intel-gmmlib libX11 ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/intel/media-driver;
> +    license = licenses.mit;

```suggestion
    license = with licenses; [ bsd3 mit ];
```
