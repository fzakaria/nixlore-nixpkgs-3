From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] datovka, libisds: init at 4.12.0 and 0.10.8; added maintainer cptMikky
Date: Sat, 16 Mar 2019 02:50:00 +0000
Message-ID: <57031.rc266186513@nixpkgs.nixlore.dev>
In-Reply-To: <57031.patch.02e78ffd66d7@nixpkgs.nixlore.dev>
References: <57031@nixpkgs.nixlore.dev> <57031.patch.02e78ffd66d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57031#discussion_r266186513
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libisds/default.nix b/pkgs/development/libraries/libisds/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "libisds-${version}";
> +  version = "0.10.8";
> +
> +
> +
> +  src = fetchurl {
> +    url = "http://xpisar.wz.cz/libisds/dist/${name}.tar.xz";

```suggestion
    url = "http://xpisar.wz.cz/libisds/dist/${pname}-${version}.tar.xz";
```
