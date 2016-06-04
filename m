From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsrtp: 1.5.4 + 2.0 as libsrtp
Date: Sat, 04 Jun 2016 19:33:16 +0000
Message-ID: <15980.patch.7ea4ca40974d@nixpkgs.nixlore.dev>
In-Reply-To: <15980@nixpkgs.nixlore.dev>
References: <15980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15980/commits/7ea4ca40974d9d7a0106bc790d8a772109c21d9e
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/srtp/2.nix | 36 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  8 ++++++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/libraries/srtp/2.nix

diff --git a/pkgs/development/libraries/srtp/2.nix b/pkgs/development/libraries/srtp/2.nix
new file mode 100644
index 000000000000..a0c415b65ca5
--- /dev/null
+++ b/pkgs/development/libraries/srtp/2.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchFromGitHub, pkgconfig
+, openssl ? null, libpcap ? null
+}:
+
+with stdenv.lib;
+stdenv.mkDerivation rec {
+  name = "libsrtp2-${version}";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "cisco";
+    repo = "libsrtp";
+    rev = "v${version}";
+    sha256 = "1ilrqryvnspbkfnzy1f4pgcjb9765d1z4cx7m9g8hxn0wx5rmysg";
+  };
+
+  buildInputs = [ pkgconfig ];
+
+  # libsrtp.pc references -lcrypto -lpcap without -L
+  propagatedBuildInputs = [ openssl libpcap ];
+
+  configureFlags = [
+    "--disable-debug"
+  ] ++ optional (openssl != null) "--enable-openssl";
+
+  postInstall = ''
+    rm -rf $out/bin
+  '';
+
+  meta = {
+    homepage = https://github.com/cisco/libsrtp;
+    description = "Secure RTP (SRTP) Reference Implementation";
+    license = licenses.bsd3;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 88bbeca62121..840a7f94a5d6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9065,6 +9065,10 @@ in
     libpcap = if stdenv.isLinux then libpcap else null;
   };
 
+  srtp2 = callPackage ../development/libraries/srtp/2.nix {
+    libpcap = if stdenv.isLinux then libpcap else null;
+  };
+
   stxxl = callPackage ../development/libraries/stxxl { parallel = true; };
 
   sqlite = lowPrio (callPackage ../development/libraries/sqlite { });
@@ -9914,6 +9918,8 @@ in
 
   ircdHybrid = callPackage ../servers/irc/ircd-hybrid { };
 
+  janus  = callPackage ../servers/janus { };
+
   jboss = callPackage ../servers/http/jboss { };
 
   jboss_mysql_jdbc = callPackage ../servers/http/jboss/jdbc/mysql { };
@@ -10260,6 +10266,8 @@ in
 
   slurm-llnl-full = appendToName "full" (callPackage ../servers/computing/slurm { });
 
+  sylkserver = callPackage ../servers/sylkserver { };
+
   tomcat5 = callPackage ../servers/http/tomcat/5.0.nix { };
 
   tomcat6 = callPackage ../servers/http/tomcat/6.0.nix { };
