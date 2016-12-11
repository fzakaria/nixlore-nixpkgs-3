From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make cross-compiling with the crossSystem argument work
Date: Sun, 11 Dec 2016 06:27:39 +0000
Message-ID: <18386.c266266007@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386#issuecomment-266266007
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for figuring that out, @dezgeg!  After I fixed that (commit 9fde656117923b3e31df26fbfadce9611bb36945 of this PR), I was able to successfully cross-compile a "Hello world" program for the Raspberry Pi and run it.

I fixed it by changing `stdenv.cross` to `cross` in the definition of `crossConfigureFlags` for GCC 5.  The reason `stdenv.cross` is null is because this PR removes some tricky circular references from nixpkgs: we use a normal stdenv without any cross-compilation (stdenv.cross is null) to build our cross compiler.  So when we are building the cross-compiler, `stdenv.cross` will be null.  Once the cross-compiler is built, then we create a stdenv with a `cross` attribute, as before.
