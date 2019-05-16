From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make a libpq package
Date: Thu, 16 May 2019 03:15:40 +0000
Message-ID: <61580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61580
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now nixpkgs only has `postgresql`, which contains much more than `libpq`.

By offering a `libpq` package like other distros, the closure size of many packages could be reduced significantly.

Even more so because `postgresql` currently depends on `systemd`. And that also means that no application or library using `libpq` can be built against `musl`, as `systemd` relies on glibc-only features and thus does not build with musl.

Tasks:

* [x] Make `postgresql` -> `systemd` dependency configurable
* [ ] Add `libpq` package containing only libpq
* [ ] Change Haskell packages so that they depend on `libpq` instead of all of postgresql
* [ ] Change other packages that can benefit from this (help wanted for the other programming languages!)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61580
