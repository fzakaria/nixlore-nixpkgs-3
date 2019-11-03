From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.systems: remove redundant mapping
Date: Sun, 03 Nov 2019 15:58:24 +0000
Message-ID: <72727.patch.c98da738023e@nixpkgs.nixlore.dev>
In-Reply-To: <72727@nixpkgs.nixlore.dev>
References: <72727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72727/commits/c98da738023ed72b78b5a4712c22f2350a7c0efb
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index ccb928eace78..0d51be4b23bc 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -91,10 +91,6 @@ rec {
           powerpcle = "ppc";
           powerpc64 = "ppc64";
           powerpc64le = "ppc64le";
-          mips = "mips";
-          mipsel = "mipsel";
-          mips64 = "mips64";
-          mips64el = "mips64el";
         }.${final.parsed.cpu.name} or final.parsed.cpu.name;
 
       emulator = pkgs: let
