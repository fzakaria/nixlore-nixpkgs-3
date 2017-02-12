From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SIGTRAP in zathura-0.3.3 in print dialog.
Date: Sun, 12 Feb 2017 16:46:00 +0000
Message-ID: <16287.c279230858@nixpkgs.nixlore.dev>
In-Reply-To: <16287@nixpkgs.nixlore.dev>
References: <16287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16287#issuecomment-279230858
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce it. According to strace, it fails trying to load gtk2 stuff, while it uses gtk-3. This is probably the cause. Some patches used in the build ([this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/zathura/djvu/gtkflags.patch) and [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/zathura/ps/gtkflags.patch)) refers to gtk2, this may be related.
