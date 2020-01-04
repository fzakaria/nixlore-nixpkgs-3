From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycdb: init at 0.7.8
Date: Sat, 04 Jan 2020 23:28:45 +0000
Message-ID: <55279.rc363060369@nixpkgs.nixlore.dev>
In-Reply-To: <55279.patch.10de850595f7@nixpkgs.nixlore.dev>
References: <55279@nixpkgs.nixlore.dev> <55279.patch.10de850595f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55279#discussion_r363060369
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tinycdb/default.nix b/pkgs/development/libraries/tinycdb/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    cp libcdb.so* $lib/lib
> +    cp cdb-shared $out/bin/cdb
> +    mv $out/lib/libcdb.a $dev/lib
> +    rmdir $out/lib
> +  '';
> +
> +  src = fetchurl {
> +    url = "http://www.corpit.ru/mjt/tinycdb/${name}.tar.gz";

```suggestion
    url = "http://www.corpit.ru/mjt/tinycdb/${pname}-${version}.tar.gz";
```
