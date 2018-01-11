From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] afew: make setuptools_scm a buildInput
Date: Thu, 11 Jan 2018 23:30:50 +0000
Message-ID: <33758.patch.6943de8c9a45@nixpkgs.nixlore.dev>
In-Reply-To: <33758@nixpkgs.nixlore.dev>
References: <33758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33758/commits/6943de8c9a45657f5bb1d224e80efd698bdd6363
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mailreaders/afew/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/afew/default.nix b/pkgs/applications/networking/mailreaders/afew/default.nix
index 3196069ea6e5..2f89a796d522 100644
--- a/pkgs/applications/networking/mailreaders/afew/default.nix
+++ b/pkgs/applications/networking/mailreaders/afew/default.nix
@@ -9,8 +9,10 @@ pythonPackages.buildPythonApplication rec {
     sha256 = "121w7bd53xyibllxxbfykjj76n81kn1vgjqd22izyh67y8qyyk5r";
   };
 
+  buildInputs = with pythonPackages; [ setuptools_scm ];
+
   propagatedBuildInputs = with pythonPackages; [
-    setuptools_scm pythonPackages.notmuch chardet
+    pythonPackages.notmuch chardet
   ] ++ stdenv.lib.optional (!pythonPackages.isPy3k) subprocess32;
 
   SETUPTOOLS_SCM_PRETEND_VERSION = "${version}";
