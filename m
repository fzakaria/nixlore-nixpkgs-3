From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Wed, 14 Nov 2018 08:51:29 +0000
Message-ID: <45950.c438584792@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-438584792
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took a look at [newly failed darwin jobs](https://hydra.nixos.org/eval/1489550?filter=x86_64-darwin&compare=1488047&full=#tabs-now-fail) and [dconf](https://hydra.nixos.org/build/84067917/nixlog/1) blocks a lot of jobs. I'm guessing the make fix needs to be ported to meson. [This upstream bug](https://gitlab.gnome.org/GNOME/dconf/issues/47) looks somewhat relevant. @matthewbauer if you're interested in looking at it?

[gst-python](https://hydra.nixos.org/build/84060962/nixlog/3) should be fixed by https://github.com/NixOS/nixpkgs/pull/46310. It might be nice having some assertions that library paths in any generated girs actually exists. Not sure if that's trivial though @jtojnar?
