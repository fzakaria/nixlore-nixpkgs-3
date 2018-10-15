From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasm: add as temporary alias to proglodyte-wasm
Date: Mon, 15 Oct 2018 01:29:02 +0000
Message-ID: <48444.patch.711a0ea2ca55@nixpkgs.nixlore.dev>
In-Reply-To: <48444@nixpkgs.nixlore.dev>
References: <48444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48444/commits/711a0ea2ca55799ffc149c2aaecf819dddcd5f63
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8fcf0baba02d..43b682675ebf 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -318,6 +318,14 @@ mapAliases ({
   xlibs = xorg; # added 2015-09
   youtubeDL = youtube-dl;  # added 2014-10-26
 
+  # added 2018-10-16
+  # TODO(ekleog): remove after 19.03 branch-off
+  # TODO(ekleog): add ‘wasm’ alias to ‘ocamlPackages.wasm’ after 19.09
+  # branch-off
+  wasm = lib.warn
+    "‘wasm’ package has been renamed ‘proglodyte-wasm’, and will be dropped in the next release"
+    proglodyte-wasm;
+
   # added 2017-05-27
   wineMinimal = winePackages.minimal;
   wineFull = winePackages.full;
