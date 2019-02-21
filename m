From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Demo, RFC] Gentoo-like use-flags
Date: Thu, 21 Feb 2019 12:21:06 +0000
Message-ID: <56110.c465979875@nixpkgs.nixlore.dev>
In-Reply-To: <56110@nixpkgs.nixlore.dev>
References: <56110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56110#issuecomment-465979875
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c all stages in `stages.nix` are overlays. Even `packageOverrides` argument is massaged to become an overlay. So overlays are not insecure, rather autoloading from `~/.config/nixpkgs/overlays` is questionable.

Yes, there is evaluation overhead. I'm comparing instantiating mpv without my overlay and with:
- totalBytes 58898944 -> 74932640 (16Mb increase)

For my system (without and with overlay and patch):
- totalBytes: 425760976 -> 473587824 (48Mb increase)

There are other problem with this overlay though: it doesn't work for `gnome2` (I had to filter out all gnome2 packages), it doesn't work in some cases for nested attributes, https://github.com/NixOS/nixpkgs/pull/44196 has to be patched to not blow up on memory even more...
