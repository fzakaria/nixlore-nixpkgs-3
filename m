From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pbis-open: init at 9.1.0
Date: Thu, 14 Nov 2019 05:23:14 +0000
Message-ID: <73282.rc346131499@nixpkgs.nixlore.dev>
In-Reply-To: <73282.patch.afebf1ee45ea@nixpkgs.nixlore.dev>
References: <73282@nixpkgs.nixlore.dev> <73282.patch.afebf1ee45ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73282#discussion_r346131499
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pbis/default.nix b/pkgs/tools/security/pbis/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    patchShebangs .
> +    sed -i -e 's/legacy//g' lwupgrade/MakeKitBuild # disable /opt/ symlinks
> +    sed -i -e 's/tdb.h//g' samba-interop/MakeKitBuild #include <tdb.h> fails but it won't affect the build
> +  '';
> +  preConfigure = ''
> +    mkdir release
> +    cd release
> +    NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -isystem ${libxml2.dev}/include/libxml2 -Wno-error=format-overflow -Wno-error=array-bounds -Wno-error=pointer-sign -Wno-error=deprecated-declarations -Wno-error=unused-variable"

future proofing in case outputs get changed
```suggestion
    NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -isystem ${lib.getDev libxml2}/include/libxml2 -Wno-error=format-overflow -Wno-error=array-bounds -Wno-error=pointer-sign -Wno-error=deprecated-declarations -Wno-error=unused-variable"
```
