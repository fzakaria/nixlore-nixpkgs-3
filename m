From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] fava: Disable tests
Date: Sat, 28 May 2016 16:36:33 +0000
Message-ID: <15785.patch.76085c6161c5@nixpkgs.nixlore.dev>
In-Reply-To: <15785@nixpkgs.nixlore.dev>
References: <15785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15785/commits/76085c6161c5de91bc7d81d539e57ecc6b495ed5
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/fava/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/fava/default.nix b/pkgs/applications/office/fava/default.nix
index 5159da0406c1..5cbd7af472d9 100644
--- a/pkgs/applications/office/fava/default.nix
+++ b/pkgs/applications/office/fava/default.nix
@@ -59,6 +59,7 @@ python3Packages.buildPythonApplication rec {
 
   buildInputs = with python3Packages; [ pytest ];
 
+  doCheck = false;
   checkPhase = "py.test";
 
   propagatedBuildInputs = with python3Packages;
