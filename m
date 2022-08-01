From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage: found duplicate version of package
Date: Mon, 01 Aug 2022 22:44:51 +0000
Message-ID: <30742.c1201806850@nixpkgs.nixlore.dev>
In-Reply-To: <30742@nixpkgs.nixlore.dev>
References: <30742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30742#issuecomment-1201806850
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `cargo vendor` has another issue: it tries to build every package under `./vendor/`, even those which are not suppose to built.

For example, if you package [TiKV](https://githib.com/tikv/tikv), even after working around 3 duplicates, you'll hit at build failure of `./vendor/libtitan_sys-0.0.1` - the package which should not be built as an independent package at all.
