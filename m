From: "Samuel Leathers" <sam@appliedtrust.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] icinga2: setting state and run dirs, patching to not create on install
Date: Tue, 19 Sep 2017 21:13:05 +0000
Message-ID: <29577.patch.cae301bd3621@nixpkgs.nixlore.dev>
In-Reply-To: <29577@nixpkgs.nixlore.dev>
References: <29577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29577/commits/cae301bd3621cd2a748eef963586adf98f07d3f4
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/icinga2/default.nix  |  6 +++-
 pkgs/servers/monitoring/icinga2/rundir.patch | 33 ++++++++++++++++++++
 2 files changed, 38 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/servers/monitoring/icinga2/rundir.patch

diff --git a/pkgs/servers/monitoring/icinga2/default.nix b/pkgs/servers/monitoring/icinga2/default.nix
index 46c459ccc64e..63f509010fd2 100644
--- a/pkgs/servers/monitoring/icinga2/default.nix
+++ b/pkgs/servers/monitoring/icinga2/default.nix
@@ -11,12 +11,16 @@ stdenv.mkDerivation rec {
     rev = "v${version}";
     sha256 = "1ilgwld1qg9nam0l3rx2ja1rnyamv90q76n4ndw9b51vsnff8qz9";
   };
+  patches = [
+    ./rundir.patch
+  ];
   cmakeFlags = [
      "-DICINGA2_PLUGINDIR=plugins"
+     "-DICINGA2_RUNDIR=/run"
+     "-DCMAKE_INSTALL_LOCALSTATEDIR=/var/lib/icinga2"
   ];
 
   MYSQL_INCLUDE_DIR="${mysql}/include/mysql";
-  ICINGA2_RUNDIR="/run/icinga2";
 
   buildInputs = [ boost yajl openssl mysql postgresql ];
   nativeBuildInputs = [ cmake flex bison ];
diff --git a/pkgs/servers/monitoring/icinga2/rundir.patch b/pkgs/servers/monitoring/icinga2/rundir.patch
new file mode 100644
index 000000000000..99d2e46436c5
--- /dev/null
+++ b/pkgs/servers/monitoring/icinga2/rundir.patch
@@ -0,0 +1,33 @@
+diff --git i/icinga-app/CMakeLists.txt w/icinga-app/CMakeLists.txt
+index 44fb877..d1ba786 100644
+--- i/icinga-app/CMakeLists.txt
++++ w/icinga-app/CMakeLists.txt
+@@ -54,4 +54,3 @@ install(
+ 
+ install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${CMAKE_INSTALL_FULL_LOCALSTATEDIR}/log/icinga2\")")
+ install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${CMAKE_INSTALL_FULL_LOCALSTATEDIR}/lib/icinga2\")")
+-install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_RUNDIR}/icinga2\")")
+diff --git i/lib/compat/CMakeLists.txt w/lib/compat/CMakeLists.txt
+index b8b4852..2300d3f 100644
+--- i/lib/compat/CMakeLists.txt
++++ w/lib/compat/CMakeLists.txt
+@@ -61,6 +61,5 @@ install(TARGETS compat RUNTIME DESTINATION ${CMAKE_INSTALL_SBINDIR} LIBRARY DEST
+ 
+ install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${CMAKE_INSTALL_FULL_LOCALSTATEDIR}/log/icinga2/compat/archives\")")
+ install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${CMAKE_INSTALL_FULL_LOCALSTATEDIR}/spool/icinga2\")")
+-install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_RUNDIR}/icinga2/cmd\")")
+ 
+ set(CPACK_NSIS_EXTRA_INSTALL_COMMANDS "${CPACK_NSIS_EXTRA_INSTALL_COMMANDS}" PARENT_SCOPE)
+diff --git i/lib/livestatus/CMakeLists.txt w/lib/livestatus/CMakeLists.txt
+index ac20b44..0d1d824 100644
+--- i/lib/livestatus/CMakeLists.txt
++++ w/lib/livestatus/CMakeLists.txt
+@@ -52,8 +52,6 @@ install_if_not_exists(
+   ${CMAKE_INSTALL_SYSCONFDIR}/icinga2/features-available
+ )
+ 
+-install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_RUNDIR}/icinga2/cmd\")")
+-
+ install(TARGETS livestatus RUNTIME DESTINATION ${CMAKE_INSTALL_SBINDIR} LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}/icinga2)
+ 
+ set(CPACK_NSIS_EXTRA_INSTALL_COMMANDS "${CPACK_NSIS_EXTRA_INSTALL_COMMANDS}" PARENT_SCOPE)
