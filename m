From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbox: Use python3 instead of python2
Date: Sat, 16 May 2020 22:49:46 +0000
Message-ID: <87846.rc426197932@nixpkgs.nixlore.dev>
In-Reply-To: <87846.patch.e38ef6faa07d@nixpkgs.nixlore.dev>
References: <87846@nixpkgs.nixlore.dev> <87846.patch.e38ef6faa07d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87846#discussion_r426197932
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/openbox/default.nix b/pkgs/applications/window-managers/openbox/default.nix
> @@ -22,15 +27,37 @@ stdenv.mkDerivation rec {
> [...]
> +    sha256 = "0k9ad731xf3l1zi3mf6ac80pal9azz4siwsv1zzg9qniksm2v0fn";
>    };
>  
> +  patches = [
> +    # Add python3 support
> +    (fetchpatch {
> +      name = "openbox-python3";
> +      url = "https://github.com/Mikachu/openbox/pull/9.patch";

This is not a stable url. It may change contents in the case of force push (unlikely in this case, but still).
Could fetch individual commits:

* https://github.com/Mikachu/openbox/commit/acfbbc4ea40932f183617bb7006700140fe5f61e.patch
* https://github.com/Mikachu/openbox/commit/bd0ca516f57a7ee6d43c663d09a275953ce56b4e.diff

or just the first patch from AUR

* https://git.archlinux.org/svntogit/community.git/plain/openbox/trunk/py3.patch?id=90cb57ef53d952bb6ab4c33a184f815bbe1791c0
