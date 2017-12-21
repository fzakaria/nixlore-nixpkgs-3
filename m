From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fixing tests for Google Compute Engine
Date: Thu, 21 Dec 2017 17:59:06 +0000
Message-ID: <32944.patch.85c70266ea7c@nixpkgs.nixlore.dev>
In-Reply-To: <32944@nixpkgs.nixlore.dev>
References: <32944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32944/commits/85c70266ea7c869dc5e2f70a608739ee5a952553
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/google-compute-engine/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/virtualization/google-compute-engine/default.nix b/pkgs/tools/virtualization/google-compute-engine/default.nix
index bd766d7c5a9f..4621fe8f1567 100644
--- a/pkgs/tools/virtualization/google-compute-engine/default.nix
+++ b/pkgs/tools/virtualization/google-compute-engine/default.nix
@@ -7,6 +7,7 @@
 , utillinux
 , boto
 , setuptools
+, mock
 }:
 
 buildPythonApplication rec {
@@ -21,6 +22,8 @@ buildPythonApplication rec {
     sha256 = "0hlzcrf6yhzan25f4wzy1vbncak9whhqzrzza026ly3sq0smmjpg";
   };
 
+  buildInputs = [ mock ];
+
   postPatch = ''
     for file in $(find google_compute_engine -type f); do
       substituteInPlace "$file" \
