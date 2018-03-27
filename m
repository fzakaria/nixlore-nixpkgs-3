From: =?utf-8?q?Bastian_K=C3=B6cher?= <git@kchr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hplip: Adds missing depdency `sip`
Date: Tue, 27 Mar 2018 10:30:35 +0000
Message-ID: <37907.patch.771c868a90f4@nixpkgs.nixlore.dev>
In-Reply-To: <37907@nixpkgs.nixlore.dev>
References: <37907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37907/commits/771c868a90f4b411a379bd20593dd7b994a5afab
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/hplip/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/drivers/hplip/default.nix b/pkgs/misc/drivers/hplip/default.nix
index ed29ee1575cc..b18ae7762df2 100644
--- a/pkgs/misc/drivers/hplip/default.nix
+++ b/pkgs/misc/drivers/hplip/default.nix
@@ -70,6 +70,7 @@ pythonPackages.buildPythonApplication {
     pygobject2
     reportlab
     usbutils
+    sip
   ] ++ stdenv.lib.optionals withQt5 [
     pyqt5
   ];
