From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Fri, 19 Oct 2018 18:31:38 +0000
Message-ID: <45950.c431456738@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-431456738
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, so this failure is a bit weird, I'm guessing it's related to linking to `gio-launch-desktop` from `$bin`: https://hydra.nixos.org/build/82891156/nixlog/1:

> different permissions in `/nix/store/sqc7x2x2qq69mr74d73spc6bjh1hjzq3-glib-2.58.1-bin/bin' and `/nix/store/mg2bjvgj4l1mwj9vh9n3aaq68g9h8qbx-glib-2.58.1/bin': 0555 <-> 0555 at /nix/store/9g4wc31j7a2xp22xpgwr0qssfxahxdzl-builder.pl line 75.
collision between `/nix/store/mg2bjvgj4l1mwj9vh9n3aaq68g9h8qbx-glib-2.58.1/bin' and `/nix/store/sqc7x2x2qq69mr74d73spc6bjh1hjzq3-glib-2.58.1-bin/bin'
builder for '/nix/store/9lfhq0bhknq40vvswywi09xyv9jgjdhm-nwjs-env.drv' failed with exit code 2
