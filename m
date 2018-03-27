From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_udisks2:_2.1.6_=E2=86=92_2.7.6?=
Date: Tue, 27 Mar 2018 20:11:43 +0000
Message-ID: <35551.c376658865@nixpkgs.nixlore.dev>
In-Reply-To: <35551@nixpkgs.nixlore.dev>
References: <35551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35551#issuecomment-376658865
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works (on top of recent staging changes) w/musl, with the following change:

https://github.com/dtzWill/nixpkgs/commit/3fd44d9caa635cf80e872a810653cebf7fcac096

Which can probably be reduced to just building `libblockdev` with `--without-dm` (and drop `dmraid` dep) which upstream says is okay/reasonable if we're only using libblockdev as a dependency of udisks2.
(See commit message for links to this)
