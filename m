From: "Samuel Leathers" <sam@appliedtrust.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] icinga2: init at 2.7.0
Date: Tue, 19 Sep 2017 21:13:00 +0000
Message-ID: <29577.patch.00593d25f501@nixpkgs.nixlore.dev>
In-Reply-To: <29577@nixpkgs.nixlore.dev>
References: <29577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29577/commits/00593d25f501c1e726b5d921bca769b6ae00acbb
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/icinga2/default.nix | 31 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/servers/monitoring/icinga2/default.nix

diff --git a/pkgs/servers/monitoring/icinga2/default.nix b/pkgs/servers/monitoring/icinga2/default.nix
new file mode 100644
index 000000000000..d994512f56d1
--- /dev/null
+++ b/pkgs/servers/monitoring/icinga2/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchFromGitHub, cmake, boost, yajl, openssl, flex, mysql, postgresql
+, bison }:
+
+stdenv.mkDerivation rec {
+  name = "icinga2-${version}";
+  version = "2.7.0";
+
+  src = fetchFromGitHub {
+    owner = "icinga";
+    repo = "icinga2";
+    rev = "v${version}";
+    sha256 = "1ilgwld1qg9nam0l3rx2ja1rnyamv90q76n4ndw9b51vsnff8qz9";
+  };
+  cmakeFlags = [
+     "-DICINGA2_PLUGINDIR=plugins"
+  ];
+
+  preConfigure = ''
+    export MYSQL_INCLUDE_DIR=${mysql}/include/mysql
+  '';
+
+  buildInputs = [ cmake boost yajl openssl flex bison mysql postgresql ];
+
+  meta = with stdenv.lib; {
+    description = "Open source monitoring system";
+    homepage    = http://www.icinga.org;
+    license     = licenses.gpl2;
+    platforms   = platforms.linux;
+    maintainers = with maintainers; [ disassembler ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7ad1b54dd5cb..a5b1f5a979af 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11581,6 +11581,8 @@ with pkgs;
     erlang = erlang_basho_R16B02;
   };
 
+  icinga2 = callPackage ../servers/monitoring/icinga2 { };
+
   influxdb = callPackage ../servers/nosql/influxdb { };
 
   mysql55 = callPackage ../servers/sql/mysql/5.5.x.nix {
