From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pythonPackages.nltk: init at 3.2.1
Date: Mon, 29 Aug 2016 12:15:38 +0000
Message-ID: <18084.patch.40e5643b8137@nixpkgs.nixlore.dev>
In-Reply-To: <18084@nixpkgs.nixlore.dev>
References: <18084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18084/commits/40e5643b81371548439664df7ac87b9e3edecbd5
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c51bcfe98c38..58f2ecd24e6e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7459,6 +7459,16 @@ in modules // {
     };
   };
 
+  nltk = buildPythonPackage (rec {
+    version = "3.2.1";
+    name = "nltk-${version}";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/n/nltk/${name}.tar.gz";
+      sha256 = "0skxbhnymwlspjkzga0f7x1hg3y50fwpfghs8g8k7fh6f4nknlym";
+    };
+  });
+
   logster = buildPythonPackage {
     name = "logster-7475c53822";
     src = pkgs.fetchgit {
