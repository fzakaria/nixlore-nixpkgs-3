From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cement: add python application
Date: Thu, 31 Dec 2026 14:55:55 +0000
Message-ID: <609852.patch.f93b5a898157@nixpkgs.nixlore.dev>
In-Reply-To: <609852@nixpkgs.nixlore.dev>
References: <609852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609852/commits/f93b5a8981575ec72c37664643cda3d93119a6f3
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c1e7a295295..6050c6a025d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1360,6 +1360,8 @@ with pkgs;
       '';
     });
 
+  cement = with python3Packages; toPythonApplication cement;
+
   cleanit = with python3Packages; toPythonApplication cleanit;
 
   clickgen = with python3Packages; toPythonApplication clickgen;
