From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Add ungoogled flag to enable ungoogled-chromium patches
Date: Thu, 29 Nov 2018 04:35:08 +0000
Message-ID: <51195.c442703408@nixpkgs.nixlore.dev>
In-Reply-To: <51195@nixpkgs.nixlore.dev>
References: <51195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51195#issuecomment-442703408
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I grepped with `patches = fetch` and found that some of them are in the form of `fetchurl`, e.g. https://github.com/NixOS/nixpkgs/blob/8d88e4f6c7b09fe811d92b346e5eafefe07a47c9/pkgs/tools/X11/xloadimage/default.nix#L31. The extracted tarball of https://cdimage.parrotsec.org/mirrors/parrot/pool/main/x/xloadimage/xloadimage_4.1-25.debian.tar.xz doesn't contain a flat list of *.patch files, rather, they are located in a `debian/patches/` dir. So I suppose `patches` does automatically traverse through the subdirs.

Though in this case, some of the patches are specific to ubuntu/debian/opensuse (https://github.com/Eloston/ungoogled-chromium/tree/master/patches), where not all the patches should be applied.
