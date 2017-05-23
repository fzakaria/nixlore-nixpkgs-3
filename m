From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python.pelican: 3.6.3 -> 3.7.1, enable tests
Date: Tue, 23 May 2017 19:44:04 +0000
Message-ID: <26030.patch.330dee016da8@nixpkgs.nixlore.dev>
In-Reply-To: <26030@nixpkgs.nixlore.dev>
References: <26030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26030/commits/330dee016da8b56cba87afa5710a0ec2f8e26372
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index de67d029fb65..51d72d0508fd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17872,20 +17872,22 @@ in {
 
   pelican = buildPythonPackage rec {
     name = "pelican-${version}";
-    version = "3.6.3";
+    version = "3.7.1";
     disabled = isPy26;
 
     src = pkgs.fetchFromGitHub {
       owner = "getpelican";
       repo = "pelican";
       rev = version;
-      sha256 = "1k572anw39rws67mvxl2w6y93y8w8q5smnwc0dd2gnnr16cc2vsh";
+      sha256 = "0nkxrb77k2bra7bqckg7f5k73wk98hcbz7rimxl8sw05b2bvd62g";
     };
 
-    patches = [ ../development/python-modules/pelican-fix-tests-with-pygments-2.1.patch ];
+    doCheck = true;
 
-    # There's still some failing tests due to pygments 2.1.3
-    doCheck = false;
+    # https://github.com/getpelican/pelican/pull/2004#issuecomment-247610716
+    checkPhase = ''
+      ${python.interpreter} -Wd -m unittest discover
+    '';
 
     buildInputs = with self; [
       pkgs.glibcLocales
@@ -17901,7 +17903,7 @@ in {
 
     propagatedBuildInputs = with self; [
       jinja2 pygments docutils pytz unidecode six dateutil feedgenerator
-      blinker pillow beautifulsoup4 markupsafe
+      blinker pillow beautifulsoup4 markupsafe lxml
     ];
 
     postPatch= ''
