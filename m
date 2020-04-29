From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] _3mux: set CGO_ENABLED=1 for linux -> darwin cross compilation
Date: Wed, 29 Apr 2020 10:38:50 +0000
Message-ID: <86309.patch.f0a932979b08@nixpkgs.nixlore.dev>
In-Reply-To: <86309@nixpkgs.nixlore.dev>
References: <86309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86309/commits/f0a932979b089f4124ecca79f850e2bcce84c974
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggested-by: Aaron Janse <aaronjanse@users.noreply.github.com>
---
 pkgs/tools/misc/3mux/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/misc/3mux/default.nix b/pkgs/tools/misc/3mux/default.nix
index e87ec30d5493..6445680f0715 100644
--- a/pkgs/tools/misc/3mux/default.nix
+++ b/pkgs/tools/misc/3mux/default.nix
@@ -13,6 +13,10 @@ buildGoModule rec {
 
   vendorSha256 = "1pyik8d1syjvwvkp7i94z1jmflw01wqpafmn1hsnbn034z4ygimd";
 
+  preBuild = ''
+    export CGO_ENABLED=${if stdenv.isLinux then "1" else "0"}
+  '';
+
   excludedPackages = [ "fuzz" ];
 
   meta = with stdenv.lib; {
