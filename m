From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: restore OpenCL support.
Date: Sun, 06 Dec 2020 22:01:48 +0000
Message-ID: <82729.rc537133333@nixpkgs.nixlore.dev>
In-Reply-To: <82729.patch.a6fb16903b7c@nixpkgs.nixlore.dev>
References: <82729@nixpkgs.nixlore.dev> <82729.patch.a6fb16903b7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82729#discussion_r537133333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -176,9 +182,22 @@ stdenv.mkDerivation {
>  
>      if [ -n "$(shopt -s nullglob; echo "$out"/lib/lib*_mesa*)" ]; then
>        # Move other drivers to a separate output
> -      mv $out/lib/lib*_mesa* $drivers/lib
> +      mv -t $drivers/lib \
> +        $out/lib/lib*_mesa*

```suggestion
      mv -t $drivers/lib $out/lib/lib*_mesa*
```
