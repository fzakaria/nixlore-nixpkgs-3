From: "regnat" <rg@regnat.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] selfoss : 2.15 -> 2016-07-31
Date: Tue, 11 Oct 2016 11:53:49 +0000
Message-ID: <19448.patch.eb182f421777@nixpkgs.nixlore.dev>
In-Reply-To: <19448@nixpkgs.nixlore.dev>
References: <19448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19448/commits/eb182f421777665fa306f4c720c36f7a1bcc4888
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/selfoss/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/web-apps/selfoss/default.nix b/pkgs/servers/web-apps/selfoss/default.nix
index 9b11e1261372..1606cc9e76bf 100644
--- a/pkgs/servers/web-apps/selfoss/default.nix
+++ b/pkgs/servers/web-apps/selfoss/default.nix
@@ -1,14 +1,14 @@
 { stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
-  name = "selfoss-${version}";
-  version = "2.15";
+  name = "selfoss-unstable-${version}";
+  version = "2016-07-31";
 
   src = fetchFromGitHub {
     owner = "SSilence";
     repo = "selfoss";
-    rev = version;
-    sha256 = "0ljpyd354yalpnqwj6xk9b9mq4h6p8jbqznapj7nvfybas8faq15";
+    rev = "ceb431ad9208e2c5e31dafe593c75e5eb8b65cf7";
+    sha256 = "00vrpw7sb95x6lwpaxrlzxyj98k98xblqcrjr236ykv0ha97xv30";
   };
 
   buildPhases = ["unpackPhase" "installPhase"];
