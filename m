From: "Alastair Pharo" <asppsa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add a meta section and add self to maintainers list
Date: Sun, 12 Oct 2014 12:20:54 +0000
Message-ID: <4494.patch.47896f5f2ae6@nixpkgs.nixlore.dev>
In-Reply-To: <4494@nixpkgs.nixlore.dev>
References: <4494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4494/commits/47896f5f2ae65498f0c46ead6e6d14d0528d5284
X-GitHub-Login: asppsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                                |  1 +
 pkgs/development/pure-modules/pure-gsl/default.nix | 11 +++++++++++
 2 files changed, 12 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 2ff11912e0e2..4abe44c7e454 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -18,6 +18,7 @@
   antono = "Antono Vasiljev <self@antono.info>";
   aristid = "Aristid Breitkreuz <aristidb@gmail.com>";
   arobyn = "Alexei Robyn <shados@shados.net>";
+  asppsa = "Alastair Pharo <asppsa@gmail.com>";
   astsmtl = "Alexander Tsamutali <astsmtl@yandex.ru>";
   aszlig = "aszlig <aszlig@redmoonstudios.org>";
   auntie = "Jonathan Glines <auntieNeo@gmail.com>";
diff --git a/pkgs/development/pure-modules/pure-gsl/default.nix b/pkgs/development/pure-modules/pure-gsl/default.nix
index 0b0d3aae4280..7315c5a72151 100644
--- a/pkgs/development/pure-modules/pure-gsl/default.nix
+++ b/pkgs/development/pure-modules/pure-gsl/default.nix
@@ -12,4 +12,15 @@ stdenv.mkDerivation {
 
   builder = ./builder.sh;
   setupHook = ./setup-hook.sh;
+
+  meta = {
+    description = "GNU Scientific Library interface for Pure";
+    homepage = http://puredocs.bitbucket.org/pure-gsl.html;
+    license = stdenv.lib.licenses.gpl3Plus;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = with stdenv.lib.maintainers;
+    [
+      asppsa
+    ];
+  };
 }
\ No newline at end of file
