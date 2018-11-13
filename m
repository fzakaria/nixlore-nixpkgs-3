From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Tue, 13 Nov 2018 14:57:43 +0000
Message-ID: <45950.c438295424@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-438295424
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done a `nix-shell maintainers/scripts/update.nix --argstr path gnome3` and did a bunch of squash commits as upstream is doing a 3.30.2 release these days. Updated spidermonkey too which builds fine locally (tested `gjs` binary).

Currently doing some sanity building. I did encounter a non--reproducable test failure in `gnome-keyring` I'm assuming that's not new?

This hopefully shouldn't cause any more breakage., but if we want to be on the safe side and freeze things I could just push the `deepin.dde-api` fix and tracker update (tracker failed non-deterministically on hydra) in order to hurry things up?
