From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Update common-config.nix
Date: Sun, 28 Aug 2016 13:15:38 +0000
Message-ID: <18058.patch.77c11619e466@nixpkgs.nixlore.dev>
In-Reply-To: <18058@nixpkgs.nixlore.dev>
References: <18058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18058/commits/77c11619e466fe224c62bb4c343ec1b123ec9a28
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 479eb20865dc..7f8083f5797d 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -45,7 +45,7 @@ with stdenv.lib;
   # Bump the maximum number of CPUs to support systems like EC2 x1.*
   # instances and Xeon Phi.
   ${optionalString (stdenv.system == "x86_64-linux") ''
-    NR_CPUS 384
+    NR_CPUS? 384
   ''}
 
   # Unix domain sockets.
