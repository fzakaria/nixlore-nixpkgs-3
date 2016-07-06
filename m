From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librsvg: 2.40.9 -> 2.40.16 (WIP)
Date: Wed, 06 Jul 2016 08:23:48 +0000
Message-ID: <16735.c230709193@nixpkgs.nixlore.dev>
In-Reply-To: <16735@nixpkgs.nixlore.dev>
References: <16735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16735#issuecomment-230709193
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
In file included from /run/user/1001/nix-build-ffmpegthumbs-4.14.3.drv-0/ffmpegthumbs-4.14.3/ffmpegthumbnailer/moviedecoder.cpp:17:0:
/run/user/1001/nix-build-ffmpegthumbs-4.14.3.drv-0/ffmpegthumbs-4.14.3/ffmpegthumbnailer/moviedecoder.h:55:31: error: 'PixelFormat' has not been declared
     void convertAndScaleFrame(PixelFormat format, int scaledSize, bool maintainAspectRatio, int& scaledWidth, int& scaledHeight);

```

ffmpegthumbs also had an issue with ffmpeg 3 the other day: https://github.com/NixOS/nixpkgs/commit/994c81c391be37b7e2cad693dd0b54e2f9b17a30

I suspect just about every DEs, image viewer and file manager depends on librsvg to render .SVGs. So, these new APIs will cause some havoc :D
