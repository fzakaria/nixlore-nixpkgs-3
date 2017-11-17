From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ckb: currently broken due to recent Qt5 changes
Date: Fri, 17 Nov 2017 00:52:11 +0000
Message-ID: <30519.c345111515@nixpkgs.nixlore.dev>
In-Reply-To: <30519@nixpkgs.nixlore.dev>
References: <30519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30519#issuecomment-345111515
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I may have a lead.

I currently have (at least) two instances of ckb in my store: one built from nixpkgs ac35504065 as part of my NixOS build, and one built from nixpkgs master (963204e) just now. The former works fine, while the latter exhibits this issue. Comparing the contents of the store paths shows that the working one contains a file named `/nix/store/.../nix-support/propagated-native-build-inputs`, which contains a reference to `/nix/store/i1mgik5x2f8akjwhjcd0r62259s89592-qtbase-5.9.1-bin`. This is the package that contains `libqxcb.so`. The version of ckb that exhibits the missing plugin problem lacks this file, so I think it's very likely that this issue is caused by `qtbase-bin` not being recorded in the `nix-support/propagated-native-build-inputs` file.

The contents of `<nixpkgs>/pkgs/tools/misc/ckb/default.nix` are unchanged between these two versions of nixpkgs, so it seems this issue is due to a change elsewhere in nixpkgs. Now running a git bisect...
