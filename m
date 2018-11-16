From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Fri, 16 Nov 2018 12:19:08 +0000
Message-ID: <45950.c439376616@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-439376616
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I would consider this complete for linux, assuming we're happy with the meson update (I think we're pretty much in agreement that cleaning the RPATH is best way to go for now right?). As far as I can tell [all new failures](https://hydra.nixos.org/eval/1489802?filter=x86_64-linux&compare=1488047&full=) (compared to master) are transient. I've run this branch (with my wayland branch on top) as my daily driver for quite a while and haven't found any regressions. `tests.gnome3` and `tests.gnome3-gdm` passes.

There's a few [actual new failures](https://hydra.nixos.org/eval/1489802?filter=x86_64-darwin&compare=1488047&full=) on darwin caused by [`dconf`](https://hydra.nixos.org/build/84067917/nixlog/1) and [`libglade`](https://hydra.nixos.org/build/84011777/nixlog/1). [`gst-python`](https://hydra.nixos.org/build/84060962/nixlog/3) fails too, but should be fixed by #46310. Not sure if any of this should be considered blocking though?
