From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Regression caused by "xorg-server: enable DRI3 (close #5381)"
Date: Sun, 04 Jan 2015 21:47:53 +0000
Message-ID: <5583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5583
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tonight I git bisected, on branch release-14.12, an issue that turned
out to be caused by commit 9ec8d3e0ac978b4a69570cc395c9e979d10770b8
("xorg-server: enable DRI3 (close #5381)").

Input from the keyboard (and mouse wheel) seem "delayed" somehow. It
affects the GUI terminals; I tested 'gnome-terminal' and 'terminator'. The
virtual consoles (ctrl-alt-f1 etc.) are not affected. Neither are GUI
programs. I tested both chromium and gedit and they both receive input
characters without any "delays".

The delays hold back input characters a little, making them first appear
either after an idle time of about 1 second, or that another input
character "pushes through the pipe".

It seems that the delay is based on a window of two characters; the
first character typed is delayed for up to 1 sec, but the next one is
immediately displayed. So char N is delayed, N+1 is immediate. And N+1
possibly brings with it the previous character, if it wasn't already
shown.

Continuously holding down a key, I notice that updates come in groups of
two, instead of normal continuous flow of (single) chars.

This happens on both my machines, which both have Intel graphics.

While bisecting, I also tested with "nixos-rebuild build-vm". The issue is not reproducible in the VM, making it clear to me that this has something to do with (Intel?) hardware. (I run GNOME 3 desktop if that matters.)

Does anyone else have this issue?

PS: A small  input delay like this may seem insignificant, but believe me, it makes working on the terminal a real pain :-)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5583
