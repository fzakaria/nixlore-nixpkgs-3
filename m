From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pqiv: add dependencies needed to enable all backends
Date: Thu, 14 Dec 2017 22:22:00 +0000
Message-ID: <32678.rc157078447@nixpkgs.nixlore.dev>
In-Reply-To: <32678.rc157077919@nixpkgs.nixlore.dev>
References: <32678@nixpkgs.nixlore.dev> <32678.rc157077919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32678#discussion_r157078447
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pqiv/default.nix b/pkgs/applications/graphics/pqiv/default.nix
> @@ -12,7 +33,13 @@ stdenv.mkDerivation (rec {
> [...]
> -  buildInputs = [ getopt which gtk3 ];
> +  buildInputs = [ getopt which gtk ]
> +    ++ stdenv.lib.optional supportArchives libarchive
> +    ++ stdenv.lib.optional supportMisc imagemagick
> +    ++ stdenv.lib.optional supportPDF poppler
> +    ++ stdenv.lib.optional supportPS libspectre
> +    ++ stdenv.lib.optional supportVideo ffmpeg
> +    ++ stdenv.lib.optional supportWebP libwebp;

Also

```
qiv = callPackage ../applications/graphics/pqiv {
  inherit (config.pqiv) enablePDF;
};
```

is a better approach, since it does not pull options from global namespace.
