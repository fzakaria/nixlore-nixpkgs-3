From: "Eric Bailey" <eric@ericb.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wakatime: 7.0.4 -> 8.0.2
Date: Fri, 26 May 2017 18:22:59 +0000
Message-ID: <26133.patch.457eac68cb34@nixpkgs.nixlore.dev>
In-Reply-To: <26133@nixpkgs.nixlore.dev>
References: <26133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26133/commits/457eac68cb34c2dac39135434326747e1d9ec764
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildPythonPackage -> buildPythonApplication
---
 pkgs/tools/misc/wakatime/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/wakatime/default.nix b/pkgs/tools/misc/wakatime/default.nix
index 0e7cd49b543d..1c61d7d4f8eb 100644
--- a/pkgs/tools/misc/wakatime/default.nix
+++ b/pkgs/tools/misc/wakatime/default.nix
@@ -2,13 +2,12 @@
 
 with pythonPackages;
 
-buildPythonPackage rec {
-  namePrefix = "";
+buildPythonApplication rec {
   name = "wakatime-${version}";
-  version = "7.0.4";
+  version = "8.0.2";
 
   src = fetchFromGitHub {
-    sha256 = "1cddabx9x11d2nxxcqlf4piysjnpfici0n5qy3n9gw81asz1djhf";
+    sha256 = "0rbjnkzjvz8mgmy44064cz8sib3x5bdjh3ffjhg9r87blnlbmcv1";
     rev = version;
     repo = "wakatime";
     owner = "wakatime";
