From: "CosmicToast" <CosmicToast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Wayland Support
Date: Fri, 27 Oct 2017 00:46:22 +0000
Message-ID: <5071.c339841024@nixpkgs.nixlore.dev>
In-Reply-To: <5071@nixpkgs.nixlore.dev>
References: <5071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5071#issuecomment-339841024
X-GitHub-Login: CosmicToast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is my understanding that kwin_wayland is now obligatory when compiling kwin, which is reinforced by a cursory glance at its cmakelists.
We already [depend on it](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/plasma-5/kwin/default.nix), and I have a (seemingly) fully functional version of it (nested sessions work just fine).

It might make sense to update the original post with:
- [x]  kwin (kde)

Might make sense to experiment with configuration (or at least getting it started manually from tty).

---- update
Checked running `startplasmacompositor`.
While it does start up, we might need to do some work in that regard - things like dri being unable to access the card (common elsewhere too) and xprop failing to figure out what the correct display is.
