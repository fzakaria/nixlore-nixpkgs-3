From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/39] flake.nix: Add check
Date: Mon, 16 Sep 2019 13:11:17 +0000
Message-ID: <68897.patch.0f913dee4862@nixpkgs.nixlore.dev>
In-Reply-To: <68897@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897/commits/0f913dee486286c9846135dd857c83d28cc9c315
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/flake.nix b/flake.nix
index 9f4535d4c51a..b4b126c9be03 100644
--- a/flake.nix
+++ b/flake.nix
@@ -12,6 +12,10 @@
         nixosSystem = import ./nixos/lib/eval-config.nix;
       };
 
+      checks.tarball = (import ./pkgs/top-level/release.nix {
+        nixpkgs = flakes.self;
+      }).tarball;
+
       builders = {
         inherit (pkgs) stdenv fetchurl;
       };
