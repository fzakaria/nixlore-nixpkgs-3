From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: patch libarchive locale handling
Date: Fri, 05 Apr 2019 04:38:28 +0000
Message-ID: <58993.rc272442275@nixpkgs.nixlore.dev>
In-Reply-To: <58993.patch.5f5dc7ee69c1@nixpkgs.nixlore.dev>
References: <58993@nixpkgs.nixlore.dev> <58993.patch.5f5dc7ee69c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58993#discussion_r272442275
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -105,6 +105,11 @@ in stdenv.mkDerivation rec {
>      sha256 = "138921kx8g6qprim558xin09xximjhsj9ss8b71ifg2m6kclym8m";
>    };
>  
> +  patches = optional archiveSupport (fetchpatch {
> +    url = "https://patch-diff.githubusercontent.com/raw/mpv-player/mpv/pull/6438.patch";

```suggestion
    url = "https://github.com/mpv-player/mpv/commit/4b2f25822a70d82afe48aeb9e2c68ccd7aa8c86c.patch";
```

Pretty sure PR diffs aren't stable until they're merged.
