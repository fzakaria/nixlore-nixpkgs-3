From: "MetaDark" <kira.bruneau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.typescript-language-server: add typescript dependency
Date: Sat, 09 Nov 2019 16:29:25 +0000
Message-ID: <73119.patch.d845152a5f11@nixpkgs.nixlore.dev>
In-Reply-To: <73119@nixpkgs.nixlore.dev>
References: <73119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73119/commits/d845152a5f11fc34c98ada6f0ac296c7b1e961de
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

typescript-language-server is a wrapper around tsserver and is useless
without it
---
 pkgs/development/node-packages/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
index ac442e2e07f2..e033f994390f 100644
--- a/pkgs/development/node-packages/default.nix
+++ b/pkgs/development/node-packages/default.nix
@@ -133,6 +133,14 @@ nodePackages // {
     '';
   };
 
+  typescript-language-server = nodePackages.typescript-language-server.override {
+    nativeBuildInputs = [ pkgs.makeWrapper ];
+    postInstall = ''
+      wrapProgram "$out/bin/typescript-language-server" \
+        --prefix PATH : ${stdenv.lib.makeBinPath [ nodePackages.typescript ]}
+    '';
+  };
+
   stf = nodePackages.stf.override {
     meta.broken = since "10";
   };
