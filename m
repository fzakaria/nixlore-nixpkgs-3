From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tachyon: Add support for jpeg, png, more platforms
Date: Mon, 09 Apr 2018 09:17:09 +0000
Message-ID: <38119.rc180032656@nixpkgs.nixlore.dev>
In-Reply-To: <38119.rc179996303@nixpkgs.nixlore.dev>
References: <38119@nixpkgs.nixlore.dev> <38119.rc179996303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38119#discussion_r180032656
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tachyon/enable-jpeg.patch b/pkgs/development/libraries/tachyon/enable-jpeg.patch
> @@ -0,0 +1,23 @@
> [...]
> + 
> + # Uncomment the following lines to enable JPEG support
> +-#USEJPEG= -DUSEJPEG
> +-#JPEGINC= -I/usr/local/include
> +-#JPEGLIB= -L/usr/local/lib -ljpeg
> ++USEJPEG= -DUSEJPEG
> ++JPEGINC= -I/usr/include
> ++JPEGLIB= -L/usr/lib -ljpeg

I think `-ljpeg` is still needed, though
