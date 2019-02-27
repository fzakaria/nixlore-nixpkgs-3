From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kodiPlugins: init vfs.{sftp, libarchive}
Date: Wed, 27 Feb 2019 18:43:43 +0000
Message-ID: <56467.rc260888963@nixpkgs.nixlore.dev>
In-Reply-To: <56467.patch.7ca5c6b3c34b@nixpkgs.nixlore.dev>
References: <56467@nixpkgs.nixlore.dev> <56467.patch.7ca5c6b3c34b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56467#discussion_r260888963
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/plugins.nix b/pkgs/applications/video/kodi/plugins.nix
> @@ -506,4 +507,64 @@ let self = rec {
> [...]
> +      repo = namespace;
> +      rev = "${version}-${rel}";
> +      sha256 = "1p21x1ncj233qa4zsi8nazcdbh0vqr36pabldmbwsp2zd5nzqz0q";
> +    };
> +
> +    meta = with stdenv.lib; {
> +      description = "RAR Virtual Filesystem add-on for Kodi";
> +      platforms = platforms.all;

Found what we might guess the license is at https://github.com/xbmc/vfs.libarchive/blob/2ba11021ef58cf7fa9ca1051e5c0d558cd2a04bc/debian/copyright#L18

I checked and it's the same for all of them.

```suggestion
      license = licenses.gpl2Plus;
      platforms = platforms.all;
```
