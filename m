From: "Kier Davis" <kierdavis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] pius: dependency on package 'six' is no longer needed
Date: Tue, 16 Jul 2019 06:48:08 +0000
Message-ID: <64870.patch.d914be56a24a@nixpkgs.nixlore.dev>
In-Reply-To: <64870@nixpkgs.nixlore.dev>
References: <64870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64870/commits/d914be56a24abce1a06c5952aad50b1f419f5944
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pius/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/security/pius/default.nix b/pkgs/tools/security/pius/default.nix
index fed63390d284..e9e8c102eaf6 100644
--- a/pkgs/tools/security/pius/default.nix
+++ b/pkgs/tools/security/pius/default.nix
@@ -19,7 +19,6 @@ python3Packages.buildPythonApplication {
   '';
 
   nativeBuildInputs = [ perl ];
-  propagatedBuildInputs = with python3Packages; [ six ];
 
   meta = {
     homepage = https://www.phildev.net/pius/;
