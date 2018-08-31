From: "Leon Schuermann" <leon.git@is.currently.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libvmi: fix libxenctrl dynamic loading
Date: Fri, 31 Aug 2018 13:00:18 +0000
Message-ID: <45865.patch.f0906c5f5d35@nixpkgs.nixlore.dev>
In-Reply-To: <45865@nixpkgs.nixlore.dev>
References: <45865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45865/commits/f0906c5f5d35aa7de52a51a84f567c65841ed639
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libvmi uses dlopen() to only require libxenctrl if the Xen hypervisor is
used. However, dlopen does not work with Nix:
https://nixos.org/nix-dev/2011-December/007413.html
Therefore, if Xen support is required, libvmi will be force-linked to
libxenctrl.
---
 pkgs/development/libraries/libvmi/default.nix     |  2 ++
 pkgs/development/libraries/libvmi/libxenctrl.diff | 13 +++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/development/libraries/libvmi/libxenctrl.diff

diff --git a/pkgs/development/libraries/libvmi/default.nix b/pkgs/development/libraries/libvmi/default.nix
index 28cfe56d59b8..672804b7f398 100644
--- a/pkgs/development/libraries/libvmi/default.nix
+++ b/pkgs/development/libraries/libvmi/default.nix
@@ -23,6 +23,8 @@ stdenv.mkDerivation rec {
     sha256 = "0wbi2nasb1gbci6cq23g6kq7i10rwi1y7r44rl03icr5prqjpdyv";
   };
 
+  patches = optional xenSupport ./libxenctrl.diff;
+
   buildInputs = [ glib libvirt json_c ] ++ (optional xenSupport xen);
   nativeBuildInputs = [ autoreconfHook bison flex pkgconfig ];
 
diff --git a/pkgs/development/libraries/libvmi/libxenctrl.diff b/pkgs/development/libraries/libvmi/libxenctrl.diff
new file mode 100644
index 000000000000..74510bbedc74
--- /dev/null
+++ b/pkgs/development/libraries/libvmi/libxenctrl.diff
@@ -0,0 +1,13 @@
+diff --git a/libvmi/Makefile.am b/libvmi/Makefile.am
+index cbf3868..bddd215 100644
+--- a/libvmi/Makefile.am
++++ b/libvmi/Makefile.am
+@@ -123,7 +123,7 @@ lib_LTLIBRARIES= libvmi.la
+ libvmi_la_SOURCES= $(h_public) $(h_private) $(drivers) $(os) $(c_sources)
+ libvmi_la_CFLAGS= -fvisibility=hidden $(GLIB_CFLAGS)
+ libvmi_la_CFLAGS+= -Wall -Wextra
+-libvmi_la_LDFLAGS= $(GLIB_LIBS) -no-undefined
++libvmi_la_LDFLAGS= $(GLIB_LIBS) -lxenctrl -no-undefined
+ libvmi_la_LDFLAGS+= -version-info $(VERSION)
+ 
+ if CONFIGFILE
