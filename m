From: "mulderr" <mulderr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] odpic: init at 2.3.2
Date: Sun, 03 Jun 2018 09:28:48 +0000
Message-ID: <41354.c394149079@nixpkgs.nixlore.dev>
In-Reply-To: <41354@nixpkgs.nixlore.dev>
References: <41354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41354#issuecomment-394149079
X-GitHub-Login: mulderr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This one](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/python-modules/cx_oracle) right?

Documentation says that ODPI-C can be used in two different ways. As a shared library or by including the source directly in another project. I think `cx_Oracle` does the latter while `odpic-raw` currently expects the former.

The patch is just fixing the path to `libclntsh`? I decided to override RPATH instead. The net effect should be identical but browsing through nixpkgs patchelf seems to be the goto solution.

Hm, while I don't have immediate use for it (other than to make `odpic-raw` work), it makes sense to me that this should be offered as a separate library in case anyone wants to use it from C/C++ etc.

Luckily, correct me if I'm wrong, this shouldn't break cx_Oracle in any way? So any project that was using odpic directly can keep using a version independent of the one in nixpkgs - for example via git submodules as cx_Oracle does.
