From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Tue, 18 Sep 2018 15:02:00 +0000
Message-ID: <45950.c422429858@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-422429858
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things are looking good. Running this branch now (with wayland commits on top). The first reboot was weird though, GDM spawned on tty2 and didn't pick up all the session files (specifically didn't show `GNOME on Xorg`), it also launched Xorg instead of wayland. I'm unable to reproduce this so :man_shrugging: .

Are we sure meson is still a problem? We haven't really found any problems with it yet right? The version that was reverted was 0.47.0 and we're using 0.47.2 now, so it might be fixed upstream. If so I'm guessing https://github.com/mesonbuild/meson/commit/833e3e7d8d6e513525b0cc1debb376fc1d83a908 was the fix. cc @dtzWill 

The hydra job compared against the correct trunk seems to mostly have transient errors (I'm guessing the tarball fails due to the temporary update hack): https://hydra.nixos.org/eval/1479257?compare=1478835
