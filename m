From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgpod: drop pygobject2
Date: Fri, 13 Dec 2019 03:14:44 +0000
Message-ID: <75555.rc357469997@nixpkgs.nixlore.dev>
In-Reply-To: <75555.patch.b3fd4fc029d6@nixpkgs.nixlore.dev>
References: <75555@nixpkgs.nixlore.dev> <75555.patch.b3fd4fc029d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75555#discussion_r357469997
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgpod/default.nix b/pkgs/development/libraries/libgpod/default.nix
> @@ -23,7 +25,7 @@ in stdenv.mkDerivation rec {
>    dontStrip = true;
>  
>    propagatedBuildInputs = [ glib libxml2 sqlite zlib sg3_utils
> -    gdk-pixbuf taglib libimobiledevice python pygobject2 mutagen ];
> +    gdk-pixbuf taglib libimobiledevice  mutagen ];

I feel like a lot of these shouldn't be propagated at all. Along with `dontStrip = true;` it inflates the closure size by a lot:

```
$ nix path-info -Sh ./result
/nix/store/1g3ipk8jqc7brx7bivhi52fqylw9v1fd-libgpod-0.8.3        417.6M
$ nix path-info -Sh ./result
/nix/store/5ha9yd4g7wik1qq0bawb57cb772k4ynp-libgpod-0.8.3         78.0M
```
