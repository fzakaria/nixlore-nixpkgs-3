From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utsushi: 3.57.0 -> 3.59.2
Date: Thu, 03 Oct 2019 13:04:42 +0000
Message-ID: <70160.c537936369@nixpkgs.nixlore.dev>
In-Reply-To: <70160@nixpkgs.nixlore.dev>
References: <70160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70160#issuecomment-537936369
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien no good ones. I just assumed they were some magic for making the epson distributed thing tarball work without actually looking into them. I'm sorry. I will incorporate them again and test the build, ~though I prefer my way of wrapping `tesseract`. What do you think in that regard?~
The manual states wrapping should be avoided in favor of patching in the `configurePhase` (https://nixos.org/nixpkgs/manual/#ssec-stdenv-functions), ~so the patches seem to be the best approach~!
Apparently, the patches do break the instalCheck. I will investigate further.
I removed the patches, and wrapped the files in question. If somebody has one of the compatible scanners, please try this out!

Using 597c8058fec8faa766e8ddfc64cb9370f4dc5e4f I was able to scan using the utsushi sane backend, but not using the `utsushi` binary (both only tested via usb).
