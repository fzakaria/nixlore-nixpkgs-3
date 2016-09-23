From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: qt5 development tools are not found
Date: Fri, 23 Sep 2016 12:15:28 +0000
Message-ID: <18871.rc80232754@nixpkgs.nixlore.dev>
In-Reply-To: <18871.rc80229866@nixpkgs.nixlore.dev>
References: <18871@nixpkgs.nixlore.dev> <18871.rc80229866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18871#discussion_r80232754
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mkvtoolnix/default.nix b/pkgs/applications/video/mkvtoolnix/default.nix
> @@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
>      expat
>      file xdg_utils boost libebml zlib
>      libmatroska libogg libvorbis flac
> -    (optional withGUI qt5.qtbase)
> +    (optional withGUI qt5.qtbase.dev)
>    ];

@romildo It's `optional` that returns a list:

```
optional = cond: elem: if cond then [elem] else [];
```
