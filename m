From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] rPackages.beautils: fix UTF-8 locale build
Date: Mon, 14 Dec 2026 19:59:14 +0000
Message-ID: <602455.patch.bfaa6b446738@nixpkgs.nixlore.dev>
In-Reply-To: <602455@nixpkgs.nixlore.dev>
References: <602455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602455/commits/bfaa6b4467383ec6beb8caae64a904bebbdd1d4d
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index f992bde43a71..33285a6ba090 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2760,6 +2760,12 @@ let
       enableParallelBuilding = false;
     });
 
+    beautils = old.beautils.overrideAttrs (attrs: {
+      env = attrs.env or { } // {
+        LC_ALL = if stdenv.hostPlatform.isDarwin then "en_US.UTF-8" else "C.UTF-8";
+      };
+    });
+
     cbq = old.cbq.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         # needed to avoid "log limit exceeded" on Hydra
