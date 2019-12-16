From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: Sign In with SSO hangs on "Connecting..."
Date: Mon, 16 Dec 2019 04:58:36 +0000
Message-ID: <73532.c565905234@nixpkgs.nixlore.dev>
In-Reply-To: <73532@nixpkgs.nixlore.dev>
References: <73532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73532#issuecomment-565905234
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit of progress. Figured out this is because Zoom requires Qt 5.9, but it was removed entirely in https://github.com/NixOS/nixpkgs/pull/73261. The last working remnants of Qt 5.9 are left in nixos-19.09, which can be used to resurrect Zoom:
```
  # suitable for overlay
  zoom-us-resurrected = let
    oldpkgs = import (fetchTarball "https://github.com/nixos/nixpkgs/archive/release-19.09.tar.gz") {};
    qt59 = oldpkgs.qt59;
    mkLibsForQt5 = oldpkgs.mkLibsForQt5;
    libsForQt59 = recurseIntoAttrs (lib.makeScope qt59.newScope mkLibsForQt5);
  in libsForQt59.callPackage <nixpkgs/pkgs/applications/networking/instant-messengers/zoom-us> { };
```
I'm pretty sure that [fix](https://github.com/NixOS/nixpkgs/pull/74289) for https://github.com/NixOS/nixpkgs/issues/74273 is incorrect, because it should rather use Qt 5.9, not latest Qt. @adisbladis I think this is exactly the case when compatibility unexpectedly breaks.
