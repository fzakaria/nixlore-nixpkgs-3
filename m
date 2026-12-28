From: "Boosted-Bonobo" <243080157+Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libtorrent-rasterbar-1_2_x: add patch file
Date: Mon, 28 Dec 2026 14:46:23 +0000
Message-ID: <608520.patch.ea7b01ed65e9@nixpkgs.nixlore.dev>
In-Reply-To: <608520@nixpkgs.nixlore.dev>
References: <608520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608520/commits/ea7b01ed65e97c2200c91fe5537452db5c518c9a
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libtorrent-rasterbar-1_2_x/python-destdir.patch | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 pkgs/by-name/li/libtorrent-rasterbar-1_2_x/python-destdir.patch

diff --git a/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/python-destdir.patch b/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/python-destdir.patch
new file mode 100644
index 000000000000..d1965bd1fa7a
--- /dev/null
+++ b/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/python-destdir.patch
@@ -0,0 +1,13 @@
+diff --git a/bindings/python/CMakeLists.txt b/bindings/python/CMakeLists.txt
+index 4e8ee816b..ff1981d84 100644
+--- a/bindings/python/CMakeLists.txt
++++ b/bindings/python/CMakeLists.txt
+@@ -106,7 +106,7 @@ endif()
+ message(STATUS "Python 3 site packages: ${_PYTHON3_SITE_ARCH}")
+ message(STATUS "Python 3 extension suffix: ${Python3_SOABI}")
+ 
+-install(TARGETS python-libtorrent DESTINATION "${_PYTHON3_SITE_ARCH}")
++install(TARGETS python-libtorrent DESTINATION "\$ENV{DESTDIR}${_PYTHON3_SITE_ARCH}")
+ 
+ if (python-egg-info)
+ 	set(SETUP_PY_IN "${CMAKE_CURRENT_SOURCE_DIR}/setup.py.cmake.in")
