From: "GTrunsec" <gtrunsec@hardenedlinux.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] update zeekctl patche
Date: Fri, 01 May 2020 05:29:51 +0000
Message-ID: <86435.patch.6445ce68c052@nixpkgs.nixlore.dev>
In-Reply-To: <86435@nixpkgs.nixlore.dev>
References: <86435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86435/commits/6445ce68c052cb1939fb39bc21de0c7f9087cf09
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/ids/zeek/zeekctl.patch         | 81 +++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 pkgs/applications/networking/ids/zeek/zeekctl.patch

diff --git a/pkgs/applications/networking/ids/zeek/zeekctl.patch b/pkgs/applications/networking/ids/zeek/zeekctl.patch
new file mode 100644
index 000000000000..a2f8e5fc05cc
--- /dev/null
+++ b/pkgs/applications/networking/ids/zeek/zeekctl.patch
@@ -0,0 +1,81 @@
+--- a/aux/zeekctl/CMakeLists.txt	2020-03-10 11:30:39.000000000 -0700
++++ b/aux/zeekctl/CMakeLists.txt	2020-03-14 14:58:48.643194358 -0700
+@@ -165,35 +165,35 @@
+     set(LOGS ${VAR}/logs)
+ endif ()
+ 
+-if ( BINARY_PACKAGING_MODE AND NOT APPLE )
+-    # Packaging for Apple-based systems does not need special logic
+-    # because many probably find it more convenient for uninstalling
+-    # when everything resides under a common prefix (since there's no
+-    # native package management system)
+-    set(perms OWNER_READ OWNER_WRITE OWNER_EXECUTE
+-              GROUP_READ GROUP_WRITE GROUP_EXECUTE
+-              WORLD_READ WORLD_WRITE WORLD_EXECUTE)
+-
+-    install(DIRECTORY DESTINATION ${SPOOL}
+-            DIRECTORY_PERMISSIONS ${perms})
+-    install(DIRECTORY DESTINATION ${SPOOL}/tmp
+-            DIRECTORY_PERMISSIONS ${perms})
+-    install(DIRECTORY DESTINATION ${LOGS}
+-            DIRECTORY_PERMISSIONS ${perms})
+-    set(EMPTY_WORLD_DIRS
+-        "${EMPTY_WORLD_DIRS} ${SPOOL} ${SPOOL}/tmp ${LOGS}"
+-        CACHE STRING "" FORCE)
+-else ()
+-    install(DIRECTORY DESTINATION ${SPOOL})
+-    install(DIRECTORY DESTINATION ${SPOOL}/tmp)
+-    install(DIRECTORY DESTINATION ${LOGS})
+-endif ()
++# if ( BINARY_PACKAGING_MODE AND NOT APPLE )
++#     # Packaging for Apple-based systems does not need special logic
++#     # because many probably find it more convenient for uninstalling
++#     # when everything resides under a common prefix (since there's no
++#     # native package management system)
++#     set(perms OWNER_READ OWNER_WRITE OWNER_EXECUTE
++#               GROUP_READ GROUP_WRITE GROUP_EXECUTE
++#               WORLD_READ WORLD_WRITE WORLD_EXECUTE)
++
++#     install(DIRECTORY DESTINATION ${SPOOL}
++#             DIRECTORY_PERMISSIONS ${perms})
++#     install(DIRECTORY DESTINATION ${SPOOL}/tmp
++#             DIRECTORY_PERMISSIONS ${perms})
++#     install(DIRECTORY DESTINATION ${LOGS}
++#             DIRECTORY_PERMISSIONS ${perms})
++#     set(EMPTY_WORLD_DIRS
++#         "${EMPTY_WORLD_DIRS} ${SPOOL} ${SPOOL}/tmp ${LOGS}"
++#         CACHE STRING "" FORCE)
++# else ()
++#     install(DIRECTORY DESTINATION ${SPOOL})
++#     install(DIRECTORY DESTINATION ${SPOOL}/tmp)
++#     install(DIRECTORY DESTINATION ${LOGS})
++# endif ()
+ 
+ file(WRITE ${CMAKE_CURRENT_BINARY_DIR}/zeekctl-config.sh
+      "# Automatically generated. Do not edit.\n")
+-install(FILES ${CMAKE_CURRENT_BINARY_DIR}/zeekctl-config.sh DESTINATION ${SPOOL})
+-InstallSymlink(${SPOOL}/zeekctl-config.sh
+-               ${PREFIX}/share/zeekctl/scripts/zeekctl-config.sh)
++# install(FILES ${CMAKE_CURRENT_BINARY_DIR}/zeekctl-config.sh DESTINATION ${SPOOL})
++# InstallSymlink(${SPOOL}/zeekctl-config.sh
++#                ${PREFIX}/share/zeekctl/scripts/zeekctl-config.sh)
+ 
+ # A couple of configuration options that are needed are placed in here.
+ configure_file(etc/zeekctl.cfg.in
+@@ -271,11 +271,11 @@
+ ########################################################################
+ ## Build Summary
+ 
+-if (SPOOL)
+-    set(spoolDir ${SPOOL})
+-else ()
+-    set(spoolDir ${CMAKE_INSTALL_PREFIX}/spool)
+-endif ()
++# if (SPOOL)
++#     set(spoolDir ${SPOOL})
++# else ()
++#     set(spoolDir ${CMAKE_INSTALL_PREFIX}/spool)
++# endif ()
+ 
+ if (LOGS)
+     set(logDir ${LOGS})
