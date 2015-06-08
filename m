From: "Boris Sukholitko" <boriss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Kernel build: copy vmlinux to $out
Date: Mon, 08 Jun 2015 14:21:08 +0000
Message-ID: <8228.patch.7301d98c3213@nixpkgs.nixlore.dev>
In-Reply-To: <8228@nixpkgs.nixlore.dev>
References: <8228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8228/commits/7301d98c3213bbeec20593ea2bf2de0debd06b6f
X-GitHub-Login: bosu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is useful for debugging kernel problems.
---
 pkgs/os-specific/linux/kernel/manual-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 963e10a59645..519fbcb82fe0 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -45,6 +45,7 @@ let
     mkdir -p $4
     cp -av $2 $4
     cp -av $3 $4
+    cp -av `dirname $3`/vmlinux $4
   ''; };
 
   commonMakeFlags = [
