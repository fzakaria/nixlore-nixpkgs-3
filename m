From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Mon, 12 Nov 2018 19:56:44 +0000
Message-ID: <45950.c438008999@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-438008999
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently failing jobs on `x86_linux` when compared to master: https://hydra.nixos.org/eval/1489224?filter=x86_64-linux&compare=1488047

Some random notes:

- [x] `gnome-keyring` works (just some weird timeout).
- [x] `atlas` builds locally
- [x] pretty sure `cntk` is a random failure (i've seen it fail and a bunch before IIRC)
- [ ] `beets` is pretty strange, reverting 3ce5bbad4e8e2739212796a10bc12f97053c933f fixes the problem for some reason. Specifically `from gi.repository import Gst` fails in some tests.
- [ ] `deepin-dde-api` fails @romildo
