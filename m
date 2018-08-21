From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eagle: 7.7 -> 9.1.2
Date: Tue, 21 Aug 2018 02:34:56 +0000
Message-ID: <44951.c414530270@nixpkgs.nixlore.dev>
In-Reply-To: <44951@nixpkgs.nixlore.dev>
References: <44951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44951#issuecomment-414530270
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rittelle: I build and run with ```git checkout origin/pr/44951 && nix-build -A eagle && ./result/bin/eagle```.

Using  ```nix-build -E 'with import <nixpkgs> { }; libsForQt5.callPackage ./eagle.nix {}'``` is not reproducible since ```<nixpkgs>``` resolves to different things depending on what's in $NIX_PATH (different glibc, qt etc.). When I'm on NixOS 18.03 it works. When I switch to unstable/master it fails, in the same way as running ```nix-build -A eagle && ./result/bin/eagle``` in the nixpkgs tree.

@Mic92: Yes, I still get the problem when using ```nix-review pr 44951``` and invoking ```eagle``` in its nix-shell. How weird that we get different result.
