From: "Hoang Xuan Phu" <phuhimself@phunehehe.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetch-kde-qt.sh: add bash safety flags
Date: Sun, 18 Sep 2016 13:35:09 +0000
Message-ID: <18727.patch.05a71f0910ea@nixpkgs.nixlore.dev>
In-Reply-To: <18727@nixpkgs.nixlore.dev>
References: <18727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18727/commits/05a71f0910ea2e7fc31489b8c9d826368b32fa97
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/fetch-kde-qt.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/maintainers/scripts/fetch-kde-qt.sh b/maintainers/scripts/fetch-kde-qt.sh
index d7a9239027d8..a2b8080e2a43 100755
--- a/maintainers/scripts/fetch-kde-qt.sh
+++ b/maintainers/scripts/fetch-kde-qt.sh
@@ -1,6 +1,8 @@
 #! /usr/bin/env nix-shell
 #! nix-shell -i bash -p coreutils findutils gnused nix wget
 
+set -efuo pipefail
+
 SRCS=
 if [ -d "$1" ]; then
     SRCS="$(pwd)/$1/srcs.nix"
