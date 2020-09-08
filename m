From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_mypaint:_1.2.1_=E2=86=92_2.0.0-beta.0?=
Date: Tue, 08 Sep 2020 03:41:27 +0000
Message-ID: <54677.c688600456@nixpkgs.nixlore.dev>
In-Reply-To: <54677@nixpkgs.nixlore.dev>
References: <54677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54677#issuecomment-688600456
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to reproduce it using `env XDG_DATA_DIRS= $(nix-build -A mypaint --no-out-link)/bin/mypaint` and fix it using `env XDG_DATA_DIRS=$(nix-build -A hicolor-icon-theme --no-out-link)/share $(nix-build -A mypaint --no-out-link)/bin/mypaint`. Should be fixed by #97416.
