From: "BBBSnowball" <BBBSnowball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] binutils, build-fhs-userenv: make use of ld fallback
Date: Tue, 04 Jan 2022 01:53:26 +0000
Message-ID: <59595.c1004472184@nixpkgs.nixlore.dev>
In-Reply-To: <59595@nixpkgs.nixlore.dev>
References: <59595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59595#issuecomment-1004472184
X-GitHub-Login: BBBSnowball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled over this issue when trying to build GrapheneOS in an fhs-userenv. The Android build system removes *all* environment variables for parts of the build (to make it reproducible) so any patch that uses special `NIX_*` environment variables won't work for this.

~I tried using a different ld.so for the fhs-userenv (similar to [this suggestion](https://github.com/NixOS/nixpkgs/pull/59595#issuecomment-483819863)) but the other one is still used. I think that I would have to patch all the binaries that use the nixpkgs ld.so (or rebuild the world).~ It fails for other reasons, namely `/etc/ld.so.cache` doesn't contain the relevant alias for the library.
