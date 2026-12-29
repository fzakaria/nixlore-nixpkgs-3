From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filebeat8: 8.19.26 -> 8.19.27
Date: Tue, 29 Dec 2026 14:48:05 +0000
Message-ID: <608954.patch.41937342bb57@nixpkgs.nixlore.dev>
In-Reply-To: <608954@nixpkgs.nixlore.dev>
References: <608954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608954/commits/41937342bb578e278258de903c57239c71f55120
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filebeat8/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/filebeat8/package.nix b/pkgs/by-name/fi/filebeat8/package.nix
index 5510c22a0091..9813fa02024b 100644
--- a/pkgs/by-name/fi/filebeat8/package.nix
+++ b/pkgs/by-name/fi/filebeat8/package.nix
@@ -8,18 +8,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "filebeat";
-  version = "8.19.26";
+  version = "8.19.27";
 
   src = fetchFromGitHub {
     owner = "elastic";
     repo = "beats";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IpQ5e7aaKlTzuNgoqQzuF79WCP5c7UzOjDZ89xcKOUI=";
+    hash = "sha256-3OFymbmSgwtzb/1EAfQHn6IeV5xo1r7tVVZtk8n7DWM=";
   };
 
   proxyVendor = true; # darwin/linux hash mismatch
 
-  vendorHash = "sha256-t50qaklDm+FLF2eq30mrbEltPDcmn9SnqjPCJGeaSIw=";
+  vendorHash = "sha256-Yf+TQv2zEppwvrLAL5Mfe/p7Ah5fYC+3+nqrYlwKmvU=";
 
   subPackages = [ "filebeat" ];
 
