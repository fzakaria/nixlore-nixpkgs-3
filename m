From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Sun, 23 Sep 2018 02:13:17 +0000
Message-ID: <45950.c423786495@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-423786495
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to get to the bottom of the `purple-facebook` problem. The change that unearthed the failure was glib now using python3 for their scripts, in particular `glib-genmarshal`.

Mercurial puts python2's setuptools in the PYTHONPATH which overrides the native `site` module (which seems quite insane). python3 somehow thinks this is perfectly fine until we also add the `enum` python2 package to PYTHONPATH too.

Since mercurial isn't actually used in the build, removing it fixes the problem.

Did not know python2 and 3 interop was this broken and insane, but there we go.

Also pushed a fix for `gnucash`.
