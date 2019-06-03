From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] libaudit: enable arm (including aarch64) support
Date: Mon, 03 Jun 2019 23:29:30 +0000
Message-ID: <62640.patch.a544eb453f25@nixpkgs.nixlore.dev>
In-Reply-To: <62640@nixpkgs.nixlore.dev>
References: <62640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62640/commits/a544eb453f251b5a6068d3c78e7a0d0cb7c1df5c
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 972c0ca809f95f76a0d6eca43cc4c4c4a34811f5)
---
 pkgs/os-specific/linux/audit/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/audit/default.nix b/pkgs/os-specific/linux/audit/default.nix
index c8edd865479e..87ca4686ab74 100644
--- a/pkgs/os-specific/linux/audit/default.nix
+++ b/pkgs/os-specific/linux/audit/default.nix
@@ -23,6 +23,8 @@ stdenv.mkDerivation rec {
     # and pulls in an extra openldap dependency otherwise
     "--disable-zos-remote"
     (if enablePython then "--with-python" else "--without-python")
+    "--with-arm"
+    "--with-aarch64"
   ];
 
   enableParallelBuilding = true;
