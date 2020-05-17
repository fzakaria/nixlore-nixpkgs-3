From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clementine: update to qt5
Date: Sun, 17 May 2020 09:52:35 +0000
Message-ID: <58353.c629771593@nixpkgs.nixlore.dev>
In-Reply-To: <58353@nixpkgs.nixlore.dev>
References: <58353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58353#issuecomment-629771593
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary produced by the derivation says that it is using Qt 4.8.7 (when I run it and click "About Qt..." in the Help menu), even though it's built with `libsForQt5.callPackage`. `ldd -v` on the binary also shows it's linking to Qt 4.8.7 libs, not Qt 5.

I think the dependency on `liblastfm` (which is a Qt4 lib in nixpkgs at the moment, though I am trying to port it to Qt5 now) is pulling in Qt 4.8, and Qt 5 is not pulled in because it is never used in the build. So it seems to me that the only thing this PR does is obscure the fact that the package depends on Qt4.

What do you think?
