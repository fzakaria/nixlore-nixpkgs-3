From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] python3Packages.rigour: unpin rapidfuzz
Date: Thu, 17 Dec 2026 22:36:37 +0000
Message-ID: <603980.patch.40d79593fd7f@nixpkgs.nixlore.dev>
In-Reply-To: <603980@nixpkgs.nixlore.dev>
References: <603980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603980/commits/40d79593fd7ff1fa3af830276725fbb1389d40a6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217223637.jRn6CSZ2GBjiipmYREsUDHDEoac7RGkw25T2bCgf6LA@z>

---
 pkgs/development/python-modules/rigour/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/rigour/default.nix b/pkgs/development/python-modules/rigour/default.nix
index 969e0cf5d256..b9c239af1cdd 100644
--- a/pkgs/development/python-modules/rigour/default.nix
+++ b/pkgs/development/python-modules/rigour/default.nix
@@ -35,6 +35,10 @@ buildPythonPackage rec {
     hatchling
   ];
 
+  pythonRelaxDeps = [
+    "rapidfuzz"
+  ];
+
   dependencies = [
     ahocorasick-rs
     babel
