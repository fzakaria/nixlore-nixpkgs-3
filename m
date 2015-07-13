From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] quake3: add botlib patch for amd64
Date: Mon, 13 Jul 2015 23:07:21 +0000
Message-ID: <8809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8809
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

botlib abuses strcpy (source and dest overlap), and the strcpy function for 64
bit intel CPU's in the latest glibc, does not like this causing the bots to not
load.

cc maintainer @edolstra.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8809
base-commit: 369febb9569bdd3ddb76d8de2db6e27441d13e9f
