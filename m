From: "Albert Peschar" <albert@peschar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amqptools: init
Date: Sat, 29 Apr 2017 07:06:33 +0000
Message-ID: <25317.patch.d6a7a35a50f0@nixpkgs.nixlore.dev>
In-Reply-To: <25317@nixpkgs.nixlore.dev>
References: <25317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25317/commits/d6a7a35a50f09f0e4f69432454d6987c080e86b8
X-GitHub-Login: apeschar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                   |  1 +
 pkgs/tools/misc/amqptools/default.nix | 36 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 3 files changed, 39 insertions(+)
 create mode 100644 pkgs/tools/misc/amqptools/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 9d5b2e21bc95..44ba2ff5712f 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -43,6 +43,7 @@
   andsild = "Anders Sildnes <andsild@gmail.com>";
   aneeshusa = "Aneesh Agrawal <aneeshusa@gmail.com>";
   antono = "Antono Vasiljev <self@antono.info>";
+  apeschar = "Albert Peschar <albert@peschar.net>";
   apeyroux = "Alexandre Peyroux <alex@px.io>";
   ardumont = "Antoine R. Dumont <eniotna.t@gmail.com>";
   aristid = "Aristid Breitkreuz <aristidb@gmail.com>";
diff --git a/pkgs/tools/misc/amqptools/default.nix b/pkgs/tools/misc/amqptools/default.nix
new file mode 100644
index 000000000000..a6f18a7b1985
--- /dev/null
+++ b/pkgs/tools/misc/amqptools/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchFromGitHub, rabbitmq-c }:
+
+stdenv.mkDerivation {
+  name = "amqptools";
+
+  buildInputs = [ rabbitmq-c ];
+
+  src = fetchFromGitHub {
+    owner = "rmt";
+    repo = "amqptools";
+    rev = "ad71013c055c04d158b92e6eafd8efa4b180300a";
+    sha256 = "0mjd88kk6j4747gw2z6sm4ng9nnaajgww5n6j02vwxp7325p4c5c";
+  };
+
+  setupEnvironment = ''
+    export AMQPTOOLS_RABBITHOME=${rabbitmq-c}
+    export AMQPTOOLS_INSTALLROOT=$out/bin
+    sed -i 's#/librabbitmq/\.libs/#/lib/#g' Makefile
+  '';
+
+  preBuildPhases = [ "setupEnvironment" ];
+
+  meta = with stdenv.lib; {
+    description = "Command Line Interface for sending and receiving AMQP messages";
+    longDescription = ''
+      amqpspawn and amqpsend allow the simple sending and receiving of AMQP
+      messages from the command line or shell scripts. You will require an
+      existing AMQP broker such as RabbitMQ to be running somewhere on an
+      accessible network. They use rabbitmq-c and the resident memory footprint
+      is under one megabyte, making them perfect for low resource environments.
+    '';
+    homepage = https://github.com/rmt/amqptools;
+    license = licenses.mpl11;
+    maintainers = with maintainers; [ apeschar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 70c7de19d43b..424142ed8b51 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -403,6 +403,8 @@ with pkgs;
 
   ammonite-repl = callPackage ../development/tools/ammonite {};
 
+  amqptools = callPackage ../tools/misc/amqptools { };
+
   amtterm = callPackage ../tools/system/amtterm {};
 
   analog = callPackage ../tools/admin/analog {};
