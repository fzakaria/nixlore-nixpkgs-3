From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fedpkg: mark as broken
Date: Mon, 04 Nov 2019 20:59:50 +0000
Message-ID: <72797.patch.829e27625e62@nixpkgs.nixlore.dev>
In-Reply-To: <72797@nixpkgs.nixlore.dev>
References: <72797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72797/commits/829e27625e62461f956a42015bb6667283883a9a
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

has been broken in nixpkgs since 2019-02-26 - don't let it stop us
rolling out a security-fixed koji
---
 pkgs/development/tools/fedpkg/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/fedpkg/default.nix b/pkgs/development/tools/fedpkg/default.nix
index 5548b20de83c..f257ae8adbf6 100644
--- a/pkgs/development/tools/fedpkg/default.nix
+++ b/pkgs/development/tools/fedpkg/default.nix
@@ -31,5 +31,6 @@ in buildPythonApplication rec {
     homepage = https://pagure.io/fedpkg;
     license = licenses.gpl2;
     maintainers = with maintainers; [ ];
+    broken = true;
   };
 }
