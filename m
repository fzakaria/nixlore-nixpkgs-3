From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cfitsio: 3.430 -> 3.450
Date: Sun, 12 May 2019 08:43:22 +0000
Message-ID: <61242.rc283126333@nixpkgs.nixlore.dev>
In-Reply-To: <61242.patch.152b1e4dbcd1@nixpkgs.nixlore.dev>
References: <61242@nixpkgs.nixlore.dev> <61242.patch.152b1e4dbcd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61242#discussion_r283126333
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cfitsio/default.nix b/pkgs/development/libraries/cfitsio/default.nix
> @@ -1,19 +1,32 @@
> [...]
>    patches = [ ./darwin-curl-config.patch ./darwin-rpath-universal.patch ];
>  
> +  configureFlags = stdenv.lib.optional (bzip2 != null) "--with-bzip2=${bzip2.dev}";
>    # Shared-only build
>    buildFlags = "shared";
>    postPatch = '' sed -e '/^install:/s/libcfitsio.a //' -e 's@/bin/@@g' -i Makefile.in
> -   '';
> +   '' ;

```suggestion
   '';
```
I guess that was not intended ^^
