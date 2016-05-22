From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixup! khal: 0.7.0 -> 0.8.2
Date: Sun, 22 May 2016 16:35:01 +0000
Message-ID: <15625.patch.e4ee804ce1b7@nixpkgs.nixlore.dev>
In-Reply-To: <15625@nixpkgs.nixlore.dev>
References: <15625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15625/commits/e4ee804ce1b7799435d3818b5619a32b84c61272
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/khal/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/misc/khal/default.nix b/pkgs/applications/misc/khal/default.nix
index 0480531a6ca3..a4431fceb826 100644
--- a/pkgs/applications/misc/khal/default.nix
+++ b/pkgs/applications/misc/khal/default.nix
@@ -27,6 +27,10 @@ python3Packages.buildPythonApplication rec {
   ];
   buildInputs = with python3Packages; [ setuptools_scm ];
 
+  checkPhase = ''
+    py.test
+  '';
+
   meta = with stdenv.lib; {
     homepage = http://lostpackets.de/khal/;
     description = "CLI calendar application";
