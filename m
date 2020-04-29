From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] _3mux: 0.2.0 -> 1.0.1
Date: Wed, 29 Apr 2020 10:38:48 +0000
Message-ID: <86309.patch.98a60478b6fc@nixpkgs.nixlore.dev>
In-Reply-To: <86309@nixpkgs.nixlore.dev>
References: <86309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86309/commits/98a60478b6fcc52626474146082beea26cef8973
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Squashed commits:
- _3mux: 0.2.0 -> 0.3.0
- _3mux: remove fuzz in postPatch
- _3mux: replace postPatch with exludedPackages
- _3mux: 0.3.0 -> 1.0.1

Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 pkgs/tools/misc/3mux/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/3mux/default.nix b/pkgs/tools/misc/3mux/default.nix
index 81ca4d946285..9c2476359ccd 100644
--- a/pkgs/tools/misc/3mux/default.nix
+++ b/pkgs/tools/misc/3mux/default.nix
@@ -2,16 +2,18 @@
 
 buildGoModule rec {
   pname = "3mux";
-  version = "0.2.0";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "aaronjanse";
     repo = pname;
     rev = "v${version}";
-    sha256 = "02ry066psvlqdyhimci7nskw4sfb70dw5z7ag7s7rz36gmx1vnmr";
+    sha256 = "0kgbqxw92ffvq8aws0rljarzsfxs8hdi8k37zx964fvigcdhrqba";
   };
 
-  vendorSha256 = "1hjzpg3q4znvgzk0wbl8rq6cq877xxdsf950bcsks92cs8386847";
+  vendorSha256 = "1pyik8d1syjvwvkp7i94z1jmflw01wqpafmn1hsnbn034z4ygimd";
+
+  excludedPackages = [ "fuzz" ];
 
   meta = with stdenv.lib; {
     description = "Terminal multiplexer inspired by i3";
@@ -21,4 +23,4 @@ buildGoModule rec {
     # TODO: fix modules build on darwin
     broken = stdenv.isDarwin;
   };
-}
\ No newline at end of file
+}
