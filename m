From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Relaxng error output from xmllint is useless
Date: Wed, 12 Nov 2014 20:48:17 +0000
Message-ID: <4966.c62790537@nixpkgs.nixlore.dev>
In-Reply-To: <4966@nixpkgs.nixlore.dev>
References: <4966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4966#issuecomment-62790537
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $ nix-build -A manual pkgs/top-level/release.nix
> these derivations will be built:
>  /nix/store/4riykn8jv7mc5xwpb6rljspjax7zxl3b-nixpkgs-manual.drv
> building path(s) ‘/nix/store/5fg5wy6gsz2sllkzyczzsfhbalipkr65-nixpkgs-manual’
> building /nix/store/5fg5wy6gsz2sllkzyczzsfhbalipkr65-nixpkgs-manual
> manual.xml:7: element para: Relax-NG validity error : Did not expect element para there
> manual.xml:16: element section: Relax-NG validity error : Did not expect element section there
> manual.xml:16: element section: Relax-NG validity error : Element chapter has extra content: section
> manual.xml:4: element info: Relax-NG validity error : Element book has extra content: info
> manual.xml fails to validate
> builder for ‘/nix/store/4riykn8jv7mc5xwpb6rljspjax7zxl3b-nixpkgs-manual.drv’ failed with exit code 3
> error: build of ‘/nix/store/4riykn8jv7mc5xwpb6rljspjax7zxl3b-nixpkgs-manual.drv’ failed
> ```
> 
> This happens when you mistype a tag name, place something in wrong part of the xml tree, etc.

And for the record: the errors were _not_ between lines 4 and 16 and 
there was a lack of para, not unexpected para element.
