From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mxt-app: init at v1.26
Date: Sun, 14 Feb 2016 01:07:23 +0000
Message-ID: <12985.patch.d2ed83ac3913@nixpkgs.nixlore.dev>
In-Reply-To: <12985@nixpkgs.nixlore.dev>
References: <12985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12985/commits/d2ed83ac391393628f6a64093176c41f0dec0898
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix             |  1 +
 pkgs/misc/mxt-app/default.nix   | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 3 files changed, 27 insertions(+)
 create mode 100644 pkgs/misc/mxt-app/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 808d78d499de..bf6cd29996d1 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -69,6 +69,7 @@
   coconnor = "Corey O'Connor <coreyoconnor@gmail.com>";
   codsl = "codsl <codsl@riseup.net>";
   codyopel = "Cody Opel <codyopel@gmail.com>";
+  colemickens = "Cole Mickens <cole.mickens@gmail.com>";
   copumpkin = "Dan Peebles <pumpkingod@gmail.com>";
   coroa = "Jonas Hörsch <jonas@chaoflow.net>";
   couchemar = "Andrey Pavlov <couchemar@yandex.ru>";
diff --git a/pkgs/misc/mxt-app/default.nix b/pkgs/misc/mxt-app/default.nix
new file mode 100644
index 000000000000..cfcba8a3a8ba
--- /dev/null
+++ b/pkgs/misc/mxt-app/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchFromGitHub, makeWrapper, autoconf, automake, libtool }:
+
+stdenv.mkDerivation rec{
+  version="1.26";
+  name = "mxt-app-${version}";
+
+  src = fetchFromGitHub {
+    owner = "atmel-maxtouch";
+    repo = "mxt-app";
+    rev = "v${version}";
+    sha256 = "07afdgh8pnhgh2372cf5pqy6p7l6w3ing2hwnvz6db8wxw59n48h";
+  };
+
+  buildInputs = [ autoconf automake libtool ];
+  preConfigure = "./autogen.sh";
+
+  meta = with stdenv.lib; {
+    description = "Command line utility for Atmel maXTouch devices";
+    homepage = http://github.com/atmel-maxtouch/mxt-app;
+    license = licenses.bsd2;
+    maintainers = [ maintainers.colemickens ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d91d975689ff..6aedc5a3c6cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2128,6 +2128,8 @@ let
 
   multitail = callPackage ../tools/misc/multitail { };
 
+  mxt-app = callPackage ../misc/mxt-app { };
+
   netperf = callPackage ../applications/networking/netperf { };
 
   netsniff-ng = callPackage ../tools/networking/netsniff-ng { };
