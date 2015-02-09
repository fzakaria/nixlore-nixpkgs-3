From: "Eric Seidel" <gridaphobe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] add hi2 haskell-indentation mode
Date: Mon, 09 Feb 2015 00:40:08 +0000
Message-ID: <6250.patch.4676d0137ba1@nixpkgs.nixlore.dev>
In-Reply-To: <6250@nixpkgs.nixlore.dev>
References: <6250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6250/commits/4676d0137ba19cf2e57116273a0e8a7099bd1774
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs-24/packages/default.nix             | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/applications/editors/emacs-24/packages/default.nix b/pkgs/applications/editors/emacs-24/packages/default.nix
index 249fa7393562..8f9c1647d8e0 100644
--- a/pkgs/applications/editors/emacs-24/packages/default.nix
+++ b/pkgs/applications/editors/emacs-24/packages/default.nix
@@ -382,6 +382,17 @@ rec {
     packageRequires = [ async ];
   });
 
+  hi2 = melpa.mkDerivation (self: {
+    pname   = "hi2";
+    version = "1.0";
+    src = fetchFromGitHub {
+      owner  = "nilcons";
+      repo   = self.pname;
+      rev    = self.version;
+      sha256 = "1s08sgbh5v59lqskd0s1dscs6dy7z5mkqqkabs3gd35agbfvbmlf";
+    };
+  });
+
   idris-mode = melpa.mkDerivation (self: {
     pname   = "idris-mode";
     version = "0.9.15";
