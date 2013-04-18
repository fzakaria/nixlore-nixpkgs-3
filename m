From: "Petr Rockai" <me@mornfall.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] Also create (/fs)/run in build-support VM bootstrap code.
Date: Thu, 18 Apr 2013 17:05:12 +0000
Message-ID: <470.patch.22b098deb1b7@nixpkgs.nixlore.dev>
In-Reply-To: <470@nixpkgs.nixlore.dev>
References: <470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470/commits/22b098deb1b7eb7978a734c3f578a72c9e86af5f
X-GitHub-Login: mornfall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 7719dd73ce8f..70352934ac7c 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -152,6 +152,8 @@ rec {
     mkdir -p /fs/etc
     ln -sf /proc/mounts /fs/etc/mtab
 
+    mkdir -p /fs/run
+
     echo "Now running: $command"
     test -n "$command"
 
