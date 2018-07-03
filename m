From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-run: init
Date: Tue, 03 Jul 2018 21:16:39 +0000
Message-ID: <41762.c402294385@nixpkgs.nixlore.dev>
In-Reply-To: <41762@nixpkgs.nixlore.dev>
References: <41762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41762#issuecomment-402294385
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. I have an issue regarding this PR (tested locally by cherry-picking to nixos-18.03). Details are here https://github.com/lutzroeder/Netron/issues/120

In short - AppImage application named `Netron` crashes with "(netron:21909): GLib-GIO-ERROR **: No GSettings schemas are installed on the system" while trying to show OpenFile GTK dialog. Interesting questions are:

1. Does the application interacts with system GTK or use its private version of the library (maybe via sockets)?
2. If it does, then how to stop this interaction? Setting XDG_DATA_DIRS or similar variables before running the appimage doesn't seem to work.

Should I open separate Issue for this?
