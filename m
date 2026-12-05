From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/68] rPackages.panpathAudit: fix build
Date: Sat, 05 Dec 2026 20:29:02 +0000
Message-ID: <598093.patch.7fc7575b3f3b@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/7fc7575b3f3b4c47c0697340b6f3141639d8570f
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202902.PSuAuVrBGKAifLSFed4X_NfZgkgvuPZ85AHtcV-k9QM@z>

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 989b20761e09..d51a056362ba 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1765,6 +1765,7 @@ let
       zlib
     ];
     pak = [ pkgs.curl ];
+    panpathAudit = [ pkgs.zlib ];
     parseLatex = [ pkgs.icu ];
     pbdZMQ = [ pkgs.zeromq ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ pkgs.darwin.binutils ];
     pcaL1 = [ pkgs.clp ];
