From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx-libpinyin: init at 0.3.3
Date: Sat, 21 May 2016 19:12:05 +0000
Message-ID: <15599.c220795301@nixpkgs.nixlore.dev>
In-Reply-To: <15599@nixpkgs.nixlore.dev>
References: <15599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15599#issuecomment-220795301
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick feedback:
- The engine is loaded fine but I get a `SIGSEGV` and fcitx crash as soon as I try to type.
- I think it would be better to keep the derivation pure and to download the data file in a `let` like done in [`fcitx-mozc`](https://github.com/crossing/nixpkgs/blob/master/pkgs/tools/inputmethods/fcitx-engines/fcitx-mozc/default.nix#L4) (That will require some manual patching of `data/CMakeLists.txt`).
- `"-DCMAKE_VERBOSE_MAKEFILE=ON"` feels superfluous
