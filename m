From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] kwin: update no-setcap-install patch
Date: Wed, 16 Oct 2019 13:26:12 +0000
Message-ID: <71232.patch.bac8b906a3df@nixpkgs.nixlore.dev>
In-Reply-To: <71232@nixpkgs.nixlore.dev>
References: <71232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71232/commits/bac8b906a3df50e574e84cde9e8b875a510d5908
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plasma-5/kwin/no-setcap-install.patch        | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/desktops/plasma-5/kwin/no-setcap-install.patch b/pkgs/desktops/plasma-5/kwin/no-setcap-install.patch
index 80aacacc6ca0..2e0ac525336e 100644
--- a/pkgs/desktops/plasma-5/kwin/no-setcap-install.patch
+++ b/pkgs/desktops/plasma-5/kwin/no-setcap-install.patch
@@ -2,14 +2,14 @@ Dont set capabilities on kwin_wayland executable at build time
 
 This is handled by security.wrappers on NixOS
 
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 48cbcdbfe..93b410ed8 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -674,15 +674,6 @@ if (HAVE_LIBCAP)
+Index: kwin-5.17.0/CMakeLists.txt
+===================================================================
+--- kwin-5.17.0.orig/CMakeLists.txt
++++ kwin-5.17.0/CMakeLists.txt
+@@ -691,15 +691,6 @@ if (HAVE_LIBCAP)
  endif()
-
- install(TARGETS kwin_wayland         ${INSTALL_TARGETS_DEFAULT_ARGS} )
+ 
+ install(TARGETS kwin_wayland ${INSTALL_TARGETS_DEFAULT_ARGS})
 -if (HAVE_LIBCAP)
 -    install(
 -    CODE "execute_process(
@@ -19,6 +19,6 @@ index 48cbcdbfe..93b410ed8 100644
 -                \$ENV{DESTDIR}${CMAKE_INSTALL_FULL_BINDIR}/kwin_wayland)"
 -    )
 -endif()
-
+ 
  add_subdirectory(platformsupport)
  add_subdirectory(plugins)
