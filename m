From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: patch libarchive locale handling
Date: Fri, 05 Apr 2019 19:06:13 +0000
Message-ID: <58993.rc272710043@nixpkgs.nixlore.dev>
In-Reply-To: <58993.patch.5f5dc7ee69c1@nixpkgs.nixlore.dev>
References: <58993@nixpkgs.nixlore.dev> <58993.patch.5f5dc7ee69c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58993#discussion_r272710043
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -105,6 +105,22 @@ in stdenv.mkDerivation rec {
>      sha256 = "138921kx8g6qprim558xin09xximjhsj9ss8b71ifg2m6kclym8m";
>    };
>  
> +  # Upstream currently relies on the system having a "C.UTF-8" locale for
> +  # libarchive, which NixOS does not have. This causes issues with at least
> +  # playback from zip files. There is currently a pull request open (6348) that

```suggestion
  # playback from zip files. There is currently a pull request open (6438) that
```
