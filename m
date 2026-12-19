From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/22] gnudatalanguage: install desktop entry
Date: Sat, 19 Dec 2026 14:19:51 +0000
Message-ID: <604678.patch.23f8f0925806@nixpkgs.nixlore.dev>
In-Reply-To: <604678@nixpkgs.nixlore.dev>
References: <604678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604678/commits/23f8f09258067063d17e5684d31f8b98fa1882b5
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/development/interpreters/gnudatalanguage/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/interpreters/gnudatalanguage/default.nix b/pkgs/development/interpreters/gnudatalanguage/default.nix
index caa7c1882dc5..045e18827eec 100644
--- a/pkgs/development/interpreters/gnudatalanguage/default.nix
+++ b/pkgs/development/interpreters/gnudatalanguage/default.nix
@@ -221,6 +221,11 @@ stdenv.mkDerivation (finalAttrs: {
     }'")
   '';
 
+  postInstall = ''
+    install -Dm644 ../doc/gdl.desktop -t $out/share/applications
+    install -Dm644 ../resource/gdl.png -t $out/share/pixmaps
+  '';
+
   passthru = {
     hdf4 = hdf4-custom;
     hdf5 = hdf5-custom;
