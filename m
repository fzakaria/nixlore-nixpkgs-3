From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] utsushi: init at 3.57.0
Date: Tue, 13 Aug 2019 19:40:33 +0000
Message-ID: <65223.rc313577693@nixpkgs.nixlore.dev>
In-Reply-To: <65223.rc313289967@nixpkgs.nixlore.dev>
References: <65223@nixpkgs.nixlore.dev> <65223.rc313289967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65223#discussion_r313577693
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/utsushi/default.nix b/pkgs/misc/drivers/utsushi/default.nix
> @@ -0,0 +1,154 @@
> [...]
> +libusb, libtiff, imagemagick, sane-backends, tesseract,
> +}:
> +
> +/*
> +Alternatively, this package could use the "community source" at 
> +https://gitlab.com/utsushi/utsushi/
> +Epson provides proprietary plugins for networking, ocr and some more
> +scanner models. Those are not (yet ?) packaged here.

I was unable to build the community sources (autoconf fails with
```
configure.ac:54: error: possibly undefined macro: AS_IF
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
configure.ac:205: error: possibly undefined macro: AC_MSG_ERROR
```
)
