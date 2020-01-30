From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libarchive: link to zstd (split zstd output)
Date: Thu, 30 Jan 2020 23:34:41 +0000
Message-ID: <78910.rc373250452@nixpkgs.nixlore.dev>
In-Reply-To: <78910.patch.414da94fedd8@nixpkgs.nixlore.dev>
References: <78910@nixpkgs.nixlore.dev> <78910.patch.414da94fedd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78910#discussion_r373250452
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libarchive/default.nix b/pkgs/development/libraries/libarchive/default.nix
> @@ -24,7 +24,8 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ pkgconfig autoreconfHook ];
>    buildInputs = [ sharutils zlib bzip2 openssl xz lzo ]
>      ++ stdenv.lib.optionals stdenv.isLinux [ e2fsprogs attr acl ]
> -    ++ stdenv.lib.optional xarSupport libxml2;
> +    ++ stdenv.lib.optional xarSupport libxml2
> +    ++ stdenv.lib.optionals (zstd != null) [ zstd ];

```suggestion
    ++ stdenv.lib.optional (zstd != null) zstd;
```
