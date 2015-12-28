From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The state of Emacs
Date: Mon, 28 Dec 2015 14:56:30 +0000
Message-ID: <11503.c167584154@nixpkgs.nixlore.dev>
In-Reply-To: <11503@nixpkgs.nixlore.dev>
References: <11503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11503#issuecomment-167584154
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After my last round of generated package updates, there are only a few packages still failing to build. Many of the build failures are due to outdated dependencies in Nixpkgs. The outdated packages (and the last person who updated them) are:
- [x] auto-complete: @gridaphobe
- [x] popup: @bcdarwin
- [x] yasnippet: @ardumont
- [x] deferred: @ardumont
- [x] paredit: @tohl
- [x] async: @gridaphobe
- [x] markdown-mode: @gridaphobe
- [x] dash: @aycanirican

If your name is on the list above, please try the generated expression for the listed package by _removing_ the corresponding entry from `emacs-packages.nix`. If the generated package works correctly, please make a PR to remove the hand-written expression so that the package will stay up-to-date in the future. If the generated package does not work correctly, please let me know.
