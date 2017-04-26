From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] lib platform parsing: Whitelist `darwin10` and `darwin14` as stopgap
Date: Wed, 26 Apr 2017 04:38:55 +0000
Message-ID: <25232.patch.80ed251f176a@nixpkgs.nixlore.dev>
In-Reply-To: <25232@nixpkgs.nixlore.dev>
References: <25232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25232/commits/80ed251f176aefa4c31a93ebb550df009d9bb49e
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something better should be done longer term to support such version
suffixes.
---
 lib/systems/parse.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 8f65a69b17ab..b9758f44fc19 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -83,6 +83,9 @@ rec {
     solaris = { execFormat = elf;     families = { inherit unix; }; };
     windows = { execFormat = pe;      families = { }; };
   } // { # aliases
+    # TODO(@Ericson2314): Handle these Darwin version suffixes more generally.
+    darwin10 = kernels.darwin;
+    darwin14 = kernels.darwin;
     win32 = kernels.windows;
   };
 
