From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrayfire-ml: init at 0.1.0
Date: Sun, 29 Nov 2020 00:47:56 +0000
Message-ID: <71513.rc532124879@nixpkgs.nixlore.dev>
In-Reply-To: <71513.patch.7095a53d2c21@nixpkgs.nixlore.dev>
References: <71513@nixpkgs.nixlore.dev> <71513.patch.7095a53d2c21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71513#discussion_r532124879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrayfire-ml/default.nix b/pkgs/development/libraries/arrayfire-ml/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +
> +  buildInputs = [ arrayfire ];
> +
> +  installPhase = ''
> +    mkdir -p $out/lib
> +    mkdir -p $out/LICENSES
> +    mkdir -p $out/share

```suggestion
    mkdir -p $out/LICENSES $out/lib $out/share
```
