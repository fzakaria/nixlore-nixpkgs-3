From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] add platform and license to package metadata.
Date: Mon, 24 Feb 2014 23:31:59 +0000
Message-ID: <1831.patch.4b6e67f6c43c@nixpkgs.nixlore.dev>
In-Reply-To: <1831@nixpkgs.nixlore.dev>
References: <1831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1831/commits/4b6e67f6c43c49dd2cb950c152d22cf59b5364a6
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/jenkins/default.nix            | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/continuous-integration/jenkins/default.nix b/pkgs/development/tools/continuous-integration/jenkins/default.nix
index 565693ddd79c..5194684261c9 100644
--- a/pkgs/development/tools/continuous-integration/jenkins/default.nix
+++ b/pkgs/development/tools/continuous-integration/jenkins/default.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
   meta = {
     description = "An extendable open source continuous integration server.";
     homepage = http://jenkins-ci.org;
+    license = stdenv.lib.licenses.mit;
+    platforms = stdenv.lib.platforms.all;
     maintainers = [ stdenv.lib.maintainers.coconnor ];
   };
 
