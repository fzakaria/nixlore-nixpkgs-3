From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg.libX11 - runtime dependency on xorg.libXcursor?
Date: Tue, 30 Jan 2024 07:48:28 +0000
Message-ID: <24137.c1916252652@nixpkgs.nixlore.dev>
In-Reply-To: <24137@nixpkgs.nixlore.dev>
References: <24137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24137#issuecomment-1916252652
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for fun I tried that idea of getting both .so files in the same package: turns out libXcursor depends directly on libX11, but it also depends on libXrender which depends on libX11, i.e. a three-package cycle. So it's looking less likely that it can work.

For completeness, a few other references in nixpkgs:
https://github.com/NixOS/nixpkgs/blob/434dd13b25bfe1db97a7bb32cf772f3493416bc3/pkgs/applications/networking/instant-messengers/ripcord/default.nix#L53
https://github.com/NixOS/nixpkgs/blob/434dd13b25bfe1db97a7bb32cf772f3493416bc3/pkgs/development/libraries/qt-5/modules/qtbase.nix#L218 (used here: https://github.com/NixOS/nixpkgs/blob/434dd13b25bfe1db97a7bb32cf772f3493416bc3/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0007-qtbase-xcursor.patch#L19)
