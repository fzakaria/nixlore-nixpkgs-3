From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] linux-libre: fix argument list
Date: Mon, 20 Aug 2018 22:49:18 +0000
Message-ID: <45411.patch.be356b3d4a2b@nixpkgs.nixlore.dev>
In-Reply-To: <45411@nixpkgs.nixlore.dev>
References: <45411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45411/commits/be356b3d4a2b54b00d34cfcaa91ffda58b6547b0
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building a system with boot.kernelPackages = pkgs.linuxPackages-libre
failed because the expression is called with extra arguments,
See linux-4.14.nix.
---
 pkgs/os-specific/linux/kernel/linux-libre.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/linux-libre.nix b/pkgs/os-specific/linux/kernel/linux-libre.nix
index 10f8cdd6c24b..2195bb7a29ce 100644
--- a/pkgs/os-specific/linux/kernel/linux-libre.nix
+++ b/pkgs/os-specific/linux/kernel/linux-libre.nix
@@ -4,6 +4,7 @@
     rev = "r15295";
     sha256 = "03kqbjy7w9zg6ry86h9sxa33z0rblznhba109lwmjwy0wx7yk1cs";
   }
+, ...
 }:
 
 let
