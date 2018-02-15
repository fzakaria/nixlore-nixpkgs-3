From: "yuriaisaka" <yuriaisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] caffe2: init at 0.8.1
Date: Thu, 15 Feb 2018 16:31:19 +0000
Message-ID: <34956.c365982798@nixpkgs.nixlore.dev>
In-Reply-To: <34956@nixpkgs.nixlore.dev>
References: <34956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34956#issuecomment-365982798
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

600b1d3 tries to fix the build failure on x86_64-darwin.
Since I don't have a working Darwin environment, shall remove darwin support for now if this attempt fails.

As for the build failure on aarch64-linux, probably `pkgs/development/libraries/opencv/3.x.nix` shall check if `stdenv.system` is one of (`x86_64-linux`, `i686-linux`, `x86_64-darwin`) before calling `installExtraFiles ippicv` at `3.x.nix:177`? As far as I understand, opencv3 works without IntelCV.
