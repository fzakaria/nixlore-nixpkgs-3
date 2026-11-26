From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] build-support/substitute: remove unused substitute-all.sh script
Date: Thu, 26 Nov 2026 20:21:34 +0000
Message-ID: <593818.patch.b50424e11ab6@nixpkgs.nixlore.dev>
In-Reply-To: <593818@nixpkgs.nixlore.dev>
References: <593818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593818/commits/b50424e11ab66c5a35b5ec4957bea67ca5b76fbf
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/substitute/substitute-all.sh | 17 -----------------
 1 file changed, 17 deletions(-)
 delete mode 100644 pkgs/build-support/substitute/substitute-all.sh

diff --git a/pkgs/build-support/substitute/substitute-all.sh b/pkgs/build-support/substitute/substitute-all.sh
deleted file mode 100644
index cffba925ce82..000000000000
--- a/pkgs/build-support/substitute/substitute-all.sh
+++ /dev/null
@@ -1,17 +0,0 @@
-eval "$preInstall"
-
-args=
-
-target=$out
-if test -n "$dir"; then
-    target=$out/$dir/$name
-    mkdir -p $out/$dir
-fi
-
-substituteAll $src $target
-
-if test -n "$isExecutable"; then
-    chmod +x $target
-fi
-
-eval "$postInstall"
