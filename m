From: "pasqui23" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] added you-get
Date: Fri, 26 Feb 2016 15:47:27 +0000
Message-ID: <13487.patch.47f90205610b@nixpkgs.nixlore.dev>
In-Reply-To: <13487@nixpkgs.nixlore.dev>
References: <13487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13487/commits/47f90205610b3145f989bc7fd870f613dd940408
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d9b111a535ce..2cd4d684be36 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22221,6 +22221,26 @@ in modules // {
     pandoc = null;
   };
 
+  you-get=buildPythonPackage rec {
+    name="you-get-${version}";
+    version="0.4.293";
+    src = pkgs.fetchFromGitHub {
+      owner = "soimort";
+      repo = "you-get";
+      rev = "v${version}";
+      sha256 = "16g1lfjhjaai1k2vfa7fw577bvar20nz8zw75nsz3qy6knla3mzn";
+    };
+    meta={
+      licenses="MIT";
+      description="A tiny command-line utility to download media contents (videos, audios, images) from the Web.";
+      homepage="https://you-get.org/";
+    };
+    disabled=!isPy3k;
+    #namePrefix="";
+    propagateBuildInputs= [pkgs.ffmpeg];
+    doCheck=false;#checks require working sites
+  };
+  
   zbase32 = buildPythonPackage (rec {
     name = "zbase32-1.1.2";
 
