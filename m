From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Sat, 20 Oct 2018 07:03:58 +0000
Message-ID: <45950.c431555765@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-431555765
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the glib problem. When rebasing on top of the `glib.bin` commits it looks like `$out/bin` was never created, so we ended up moving `gio-launch-desktop` to `$out/bin` as opposed to `$out/bin/`. Pushed a fixup commit that creates the directory before moving.
