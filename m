From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] irori-unwrapped: add protontricks to wrapper
Date: Thu, 17 Dec 2026 15:12:31 +0000
Message-ID: <603810.patch.0edc4043e828@nixpkgs.nixlore.dev>
In-Reply-To: <603810@nixpkgs.nixlore.dev>
References: <603810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603810/commits/0edc4043e828953ad0bf3ade43e5bbf3840f26cf
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/irori-unwrapped/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ir/irori-unwrapped/package.nix b/pkgs/by-name/ir/irori-unwrapped/package.nix
index e2aa350db0d1..efdf373d9f99 100644
--- a/pkgs/by-name/ir/irori-unwrapped/package.nix
+++ b/pkgs/by-name/ir/irori-unwrapped/package.nix
@@ -30,6 +30,7 @@
   perl,
   pkg-config,
   procps,
+  protontricks,
   pulseaudio,
   python3,
   rustPlatform,
@@ -190,6 +191,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
               umu-launcher # Proton games
             ]
           )
+        } ${
+          lib.optionalString (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64)
+            "--suffix PATH : ${lib.makeBinPath [ protontricks ]}"
         }
     ''
     + lib.optionalString stdenv.hostPlatform.isLinux ''
