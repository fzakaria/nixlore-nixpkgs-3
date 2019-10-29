From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nats-server: rename (from gnatsd), 1.4.0 -> 2.1.0
Date: Tue, 29 Oct 2019 00:47:56 +0000
Message-ID: <72206.patch.5a3212e2fd51@nixpkgs.nixlore.dev>
In-Reply-To: <72206@nixpkgs.nixlore.dev>
References: <72206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72206/commits/5a3212e2fd51c6ee20e4980919a72a751af63e70
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/servers/gnatsd/default.nix      | 26 --------------------------
 pkgs/servers/nats-server/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/aliases.nix           |  6 +++++-
 pkgs/top-level/all-packages.nix      |  2 +-
 4 files changed, 31 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/servers/gnatsd/default.nix
 create mode 100644 pkgs/servers/nats-server/default.nix

diff --git a/pkgs/servers/gnatsd/default.nix b/pkgs/servers/gnatsd/default.nix
deleted file mode 100644
index 1bb2ebc4f868..000000000000
--- a/pkgs/servers/gnatsd/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{  buildGoPackage, fetchFromGitHub, lib  }:
-
-with lib;
-
-buildGoPackage rec {
-  pname = "gnatsd";
-  version = "1.4.0";
-  rev = "v${version}";
-
-  goPackagePath = "github.com/nats-io/gnatsd";
-
-  src = fetchFromGitHub {
-    inherit rev;
-    owner = "nats-io";
-    repo = "gnatsd";
-    sha256 = "0wxdvaxl273kd3wcas634hx1wx5piljgbfr6vhf669b1frkgrh2b";
-  };
-
-  meta = {
-    description = "High-Performance server for NATS";
-    license = licenses.asl20;
-    maintainers = [ maintainers.swdunlop ];
-    homepage = https://nats.io/;
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/servers/nats-server/default.nix b/pkgs/servers/nats-server/default.nix
new file mode 100644
index 000000000000..7f75579b51c6
--- /dev/null
+++ b/pkgs/servers/nats-server/default.nix
@@ -0,0 +1,25 @@
+{  buildGoPackage, fetchFromGitHub, lib  }:
+
+with lib;
+
+buildGoPackage rec {
+  pname   = "nats-server";
+  version = "2.1.0";
+
+  goPackagePath = "github.com/nats-io/${pname}";
+
+  src = fetchFromGitHub {
+    rev    = "v${version}";
+    owner  = "nats-io";
+    repo   = pname;
+    sha256 = "1zp43v69cawbp6bpby1vx51z6nyv8gxnnl2qkhwr9zrgnhlcflnl";
+  };
+
+  meta = {
+    description = "High-Performance server for NATS";
+    license = licenses.asl20;
+    maintainers = [ maintainers.swdunlop ];
+    homepage = https://nats.io/;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5b455d629143..02f2d18ad359 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -463,4 +463,8 @@ mapAliases ({
   ocaml_4_01_0 = ocamlPackages_4_01_0.ocaml;
   ocaml_4_02   = ocamlPackages_4_02.ocaml;
   ocaml_4_03   = ocamlPackages_4_03.ocaml;
-}))
+}) // {
+
+  # added 2019-10-28
+  gnatsd = nats-server;
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 827416fd369e..4d87001b2b7c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14843,7 +14843,7 @@ in
 
   glabels = callPackage ../applications/graphics/glabels { };
 
-  gnatsd = callPackage ../servers/gnatsd { };
+  nats-server = callPackage ../servers/nats-server { };
 
   gofish = callPackage ../servers/gopher/gofish { };
 
