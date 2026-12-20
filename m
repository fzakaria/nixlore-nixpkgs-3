From: "kraftnix" <kraftnix@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] music-assistant: add deezer-python-gql when providers.deezer is enabled
Date: Sun, 20 Dec 2026 07:33:24 +0000
Message-ID: <604964.patch.081507975b48@nixpkgs.nixlore.dev>
In-Reply-To: <604964@nixpkgs.nixlore.dev>
References: <604964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604964/commits/081507975b483992bb90aaca55d43ec1c250bd54
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/music-assistant/providers.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
index 0545da170d15..201ae62e126f 100644
--- a/pkgs/by-name/mu/music-assistant/providers.nix
+++ b/pkgs/by-name/mu/music-assistant/providers.nix
@@ -90,8 +90,9 @@
     ];
     deezer =
       ps: with ps; [
+        deezer-python-gql
         pycryptodome
-      ]; # missing deezer-python-gql
+      ];
     digitally_incorporated = ps: [
     ];
     dlna =
