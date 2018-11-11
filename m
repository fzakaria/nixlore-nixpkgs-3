From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Sun, 11 Nov 2018 08:19:53 +0000
Message-ID: <45950.c437651775@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-437651775
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, looks like the meson RPATH fix is working (the hydra build looks okay at least).

Tested the current build out but gnome-shell wouldn't start. Ran `gnome-shell` from the console directly, `dbus-run-session gnome-shell --wayland`, which made it clear that we're having trouble with our gir/typelib files. The `shared-libraries` are pointing at `lib/libname.so` instead of the correct `lib/gnome-shell/libname.so`.

I've been running an old version of this branch sucessfully, using `meson-0.47.2` and `gnome-shell-3.30.0`. I tried to build `gnome-shell-3.30.0` but it had the same typelib issue, making it fairly certain the problem arises from the `meson-0.48.1` upgrade. In particular there's a large refactor of `gnome.generate_gir` in 0.47.2 -> 0.48.1.

Linking the libraries from `lib/gnome-shell` to `lib/` does fix the issue, but is obviously pretty ad-hoc, so a root cause fix would be much better.
