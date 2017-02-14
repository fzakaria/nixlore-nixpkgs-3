From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixpkgs release tarball won't build with strange "llegal name" error
Date: Tue, 14 Feb 2017 12:10:49 +0000
Message-ID: <22788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22788
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a git checkout of the Nixpkgs `master` at `~/.nix-defexpr`. Now, trying to build the Nixpkgs release tarball from that location fails:

~~~
$ nix-build ~/.nix-defexpr/pkgs/top-level/release.nix -A tarball --show-trace
error: while evaluating the attribute ‘src’ of the derivation ‘nixpkgs-tarball-17.03pre1234.abcdef’ at /home/simons/.nix-defexpr/pkgs/build-support/release/source-tarball.nix:81:5:
illegal name: ‘.nix-defexpr’
~~~

If I move the repository to some other location, i.e. `/tmp/nixpkgs`, then it works.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22788
