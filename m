From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Add myself as a maintainer to erlang R16B1 and elixir.
Date: Fri, 09 Aug 2013 14:34:57 +0000
Message-ID: <811.patch.31083cd226cb@nixpkgs.nixlore.dev>
In-Reply-To: <811@nixpkgs.nixlore.dev>
References: <811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/811/commits/31083cd226cb4663983858fc773d67ef30637372
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/development/interpreters/elixir/default.nix        | 2 ++
 pkgs/development/interpreters/erlang/R16B01.nix         | 4 +++-
 pkgs/development/tools/build-managers/rebar/default.nix | 1 +
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/elixir/default.nix b/pkgs/development/interpreters/elixir/default.nix
index 760182406d53..ffa4402a72a7 100644
--- a/pkgs/development/interpreters/elixir/default.nix
+++ b/pkgs/development/interpreters/elixir/default.nix
@@ -31,5 +31,7 @@ stdenv.mkDerivation {
     '';
 
     platforms = stdenv.lib.platforms.linux;
+
+    maintainers = [ stdenv.lib.maintainers.the-kenny ];
   };
 }
diff --git a/pkgs/development/interpreters/erlang/R16B01.nix b/pkgs/development/interpreters/erlang/R16B01.nix
index 7f41a2258593..902af75d4949 100644
--- a/pkgs/development/interpreters/erlang/R16B01.nix
+++ b/pkgs/development/interpreters/erlang/R16B01.nix
@@ -40,6 +40,8 @@ stdenv.mkDerivation {
     '';
 
     platforms = stdenv.lib.platforms.linux;
-    maintainers = [ stdenv.lib.maintainers.simons ];
+    # Note: Maintainer of prev. erlang version was simons. If he wants
+    # to continue maintaining erlang I'm totally ok with that.
+    maintainers = [ stdenv.lib.maintainers.the-kenny ];
   };
 }
diff --git a/pkgs/development/tools/build-managers/rebar/default.nix b/pkgs/development/tools/build-managers/rebar/default.nix
index bb230304496b..68eacf8d2ea4 100644
--- a/pkgs/development/tools/build-managers/rebar/default.nix
+++ b/pkgs/development/tools/build-managers/rebar/default.nix
@@ -31,5 +31,6 @@ stdenv.mkDerivation {
       '';
 
     platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.the-kenny ];
   };
 }
