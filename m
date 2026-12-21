From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dwarf-fortress-packages.dwarf-fortress_0_44_12.dfhack: fix build with CMake 4
Date: Mon, 21 Dec 2026 01:56:12 +0000
Message-ID: <605309.patch.426602fbc832@nixpkgs.nixlore.dev>
In-Reply-To: <605309@nixpkgs.nixlore.dev>
References: <605309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605309/commits/426602fbc8322254f0152e689fab762b568a5e51
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit a19aba6f96e4c967134c66c6b839284beb743a44)
---
 pkgs/by-name/dw/dwarf-fortress/dfhack/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/dw/dwarf-fortress/dfhack/default.nix b/pkgs/by-name/dw/dwarf-fortress/dfhack/default.nix
index 108f3bbe908f..9bfa9f1b2934 100644
--- a/pkgs/by-name/dw/dwarf-fortress/dfhack/default.nix
+++ b/pkgs/by-name/dw/dwarf-fortress/dfhack/default.nix
@@ -208,6 +208,9 @@ stdenv.mkDerivation {
     # Ruby support with dfhack is very spotty and was removed in version 50.
     "-DBUILD_RUBY=OFF"
   ]
+  ++ optionals (versionOlder version "0.47") [
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ]
   ++ optionals enableStoneSense [
     "-DBUILD_STONESENSE=ON"
     "-DSTONESENSE_INTERNAL_SO=OFF"
