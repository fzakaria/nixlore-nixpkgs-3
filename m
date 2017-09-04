From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcomix: Disable test suite for now
Date: Mon, 04 Sep 2017 09:53:47 +0000
Message-ID: <28965.patch.4912c68aca2e@nixpkgs.nixlore.dev>
In-Reply-To: <28965@nixpkgs.nixlore.dev>
References: <28965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28965/commits/4912c68aca2ecd7f9950ab7d23d21703e1c0276e
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regression introduced by
94351197cd40d7e2d22e8a971e888b8333764cb5

Exactly the same problem (and solution) that here:
bd2aeb4883176554214bdf2af404b88eb09d83fa
---
 pkgs/applications/graphics/mcomix/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/graphics/mcomix/default.nix b/pkgs/applications/graphics/mcomix/default.nix
index 20c01f77bbf8..318c2caee6f1 100644
--- a/pkgs/applications/graphics/mcomix/default.nix
+++ b/pkgs/applications/graphics/mcomix/default.nix
@@ -11,6 +11,10 @@ python27Packages.buildPythonApplication rec {
 
     propagatedBuildInputs = with python27Packages; [ pygtk pillow ];
 
+    postPatch = ''
+      sed -i -e '/test_suite/d' setup.py
+    '';
+
     meta = {
       description = "Image viewer designed to handle comic books";
 
