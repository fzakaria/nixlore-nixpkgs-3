From: "Kier Davis" <kierdavis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] pius: use pname+version instead of name
Date: Tue, 16 Jul 2019 06:48:09 +0000
Message-ID: <64870.patch.97ef23794b57@nixpkgs.nixlore.dev>
In-Reply-To: <64870@nixpkgs.nixlore.dev>
References: <64870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64870/commits/97ef23794b57a54b9df4398e0c77946e5dc841bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pius/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/pius/default.nix b/pkgs/tools/security/pius/default.nix
index e9e8c102eaf6..6ae69505f066 100644
--- a/pkgs/tools/security/pius/default.nix
+++ b/pkgs/tools/security/pius/default.nix
@@ -2,8 +2,9 @@
 
 let version = "3.0.0"; in
 python3Packages.buildPythonApplication {
-  name = "pius-${version}";
+  pname = "pius";
   namePrefix = "";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "jaymzh";
