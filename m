From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnash: fix compilation with libgif 5.2
Date: Tue, 19 Nov 2019 23:08:00 +0000
Message-ID: <73040.rc348217065@nixpkgs.nixlore.dev>
In-Reply-To: <73040.patch.13c781d445a4@nixpkgs.nixlore.dev>
References: <73040@nixpkgs.nixlore.dev> <73040.patch.13c781d445a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73040#discussion_r348217065
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/gnash/default.nix b/pkgs/misc/gnash/default.nix
> @@ -93,6 +93,13 @@ stdenv.mkDerivation {
>      ++ optionals enablePlugins   [ xulrunner npapi_sdk ]
>      ++ optionals enableGTK       [ gtk2 gnome2.gtkglext gnome2.GConf ];
>  
> +  patches = [
> +    (fetchpatch { # fix compilation due to bad detection of libgif version: https://savannah.gnu.org/patch/index.php?9873
> +      url = "https://savannah.gnu.org/patch/download.php?file_id=47859";

I got a redirect to this URL, may help with the hash mismatch
```suggestion
      url = "https://savannah.gnu.org/file/DGifCloseFile-update.patch?file_id=47859";
```
