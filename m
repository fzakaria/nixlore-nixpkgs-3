From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] notero 2.1.1 needs pyqt5
Date: Fri, 29 Nov 2019 01:40:08 +0000
Message-ID: <74560.patch.f93b0e498e0a@nixpkgs.nixlore.dev>
In-Reply-To: <74560@nixpkgs.nixlore.dev>
References: <74560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74560/commits/f93b0e498e0aaf1fb2b15369998bf20ee6a911c8
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/qnotero/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/qnotero/default.nix b/pkgs/applications/office/qnotero/default.nix
index 9c38352b36ff..d6ba6b0c4387 100644
--- a/pkgs/applications/office/qnotero/default.nix
+++ b/pkgs/applications/office/qnotero/default.nix
@@ -13,7 +13,7 @@ python3Packages.buildPythonPackage rec {
     sha256 = "16ckcjxa3dgmz1y8gd57q2h84akra3j4bgl4fwv4m05bam3ml1xs";
   };
 
-  propagatedBuildInputs = [ python3Packages.pyqt4 ];
+  propagatedBuildInputs = [ python3Packages.pyqt5 ];
 
   patchPhase = ''
       substituteInPlace ./setup.py \
