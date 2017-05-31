From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.rarfile: use free libarchive by default.
Date: Wed, 31 May 2017 03:56:53 +0000
Message-ID: <26268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26268
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`unrar` is a non-free package, so it should only be used on request.
rarfile can use the rar-mode of `libarchive` instead, which should work well
enough for most cases.

###### Motivation for this change

Packages like `beets` were broken, because they suddenly depended on unfree `unrar`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26268
base-commit: 102a85a486b18322e020b789f9ecf03817b6db7b
