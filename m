From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add new package for charybdis ircd
Date: Thu, 19 Feb 2015 18:51:01 +0000
Message-ID: <6457.patch.57f5b7f75d9b@nixpkgs.nixlore.dev>
In-Reply-To: <6457@nixpkgs.nixlore.dev>
References: <6457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6457/commits/57f5b7f75d9b6528e2aa586b3cb565777c88145c
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/irc/charybdis/default.nix | 31 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/servers/irc/charybdis/default.nix

diff --git a/pkgs/servers/irc/charybdis/default.nix b/pkgs/servers/irc/charybdis/default.nix
new file mode 100644
index 000000000000..30db11e48957
--- /dev/null
+++ b/pkgs/servers/irc/charybdis/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchFromGitHub, zlib, openssl, bison, flex }:
+
+stdenv.mkDerivation rec {
+  name = "charybdis-3.4.2-git22e4a9b";
+
+  src = fetchFromGitHub {
+    owner = "atheme";
+    repo = "charybdis";
+    rev = "22e4a9bc2b34915bf6e907e90d60bf7d002c7dc5";
+    sha256 = "0i22hc9al1g6ffa6vqw0lxdy1zj2y0ixgmmhi0kbc3j6xqp78kwj";
+  };
+
+  configureFlags = [
+    "--sysconfdir=/etc/charybdis"
+    "--localstatedir=/var"
+    "--disable-assert"
+    "--enable-openssl=${openssl}"
+    "--enable-ipv6"
+    "--with-program-prefix=charybdis-"
+  ];
+
+  buildInputs = [ zlib openssl bison flex ];
+
+  meta = {
+    description = "Charybdis IRC Daemon";
+    homepage    = http://www.atheme.org/projects/charybdis.html;
+    license     = stdenv.lib.licenses.gpl2;
+    maintainers = [ stdenv.lib.maintainers.fpletz ];
+    platforms   = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3a4256185dbc..17ee2a716b53 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -717,6 +717,8 @@ let
 
   corosync = callPackage ../servers/corosync { };
 
+  charybdis = callPackage ../servers/irc/charybdis { };
+
   cherrytree = callPackage ../applications/misc/cherrytree { };
 
   chntpw = callPackage ../tools/security/chntpw { };
