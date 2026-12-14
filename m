From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] rPackages.bnviewer: fix UTF-8 locale build
Date: Mon, 14 Dec 2026 19:59:16 +0000
Message-ID: <602455.patch.bff7b2ff918c@nixpkgs.nixlore.dev>
In-Reply-To: <602455@nixpkgs.nixlore.dev>
References: <602455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602455/commits/bff7b2ff918c213e3783fb5a0ce0d8eb84c38dc8
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3515eb6bc720..0ca9a9287ae3 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2772,6 +2772,12 @@ let
       };
     });
 
+    bnviewer = old.bnviewer.overrideAttrs (attrs: {
+      env = attrs.env or { } // {
+        LC_ALL = if stdenv.hostPlatform.isDarwin then "en_US.UTF-8" else "C.UTF-8";
+      };
+    });
+
     cbq = old.cbq.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         # needed to avoid "log limit exceeded" on Hydra
