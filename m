From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for wrapQtAppsHook
Date: Wed, 11 Sep 2019 01:16:12 +0000
Message-ID: <65399.c530178661@nixpkgs.nixlore.dev>
In-Reply-To: <65399@nixpkgs.nixlore.dev>
References: <65399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65399#issuecomment-530178661
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like [mlt](https://github.com/NixOS/nixpkgs/blob/69d58ee24506e2b3b5aff347ae3b0791110340ec/pkgs/development/libraries/mlt/qt-5.nix) might not be properly wrapped, which could be the rendering problem. No idea yet on the launching from a terminal problem.

Edit: I made the suggested changes to the mlt/qt5.nix expression (taking `mkDerivation` as a parameter), but nothing is changed: `kdenlive` segfaults when started from a terminal; starts okay from the launcher, but rendering fails with the same error message as  above.

Edit 2: It turned out I had konsole toggled with "Pin to Task Manager" on the desktop. This created a multi-QT environment as the pinned version was stale; that was the cause of `kdenlive` segfaulting when launched from the terminal. Rendering crash still under investigation.
