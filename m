From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtmanager: disable openstack support by default
Date: Wed, 03 May 2017 12:57:31 +0000
Message-ID: <25481.patch.064f8a0555c3@nixpkgs.nixlore.dev>
In-Reply-To: <25481@nixpkgs.nixlore.dev>
References: <25481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25481/commits/064f8a0555c3859e6345d564b27b58da99d79535
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

os-testr was marked as broken [1] because of a pbr bump [2].
virtmanager depends indirectly on os-testr, however, both dependencies
using os-testr are optional. Therefore, we disable them by default to
maintain a working virtmanager.

[1] 52b1995250c5dd7443c69818d469ef7db0299ffd

[2] 6eac5fd13e19503f9fc57f4db7b9796f833a88d4
---
 .../virtualization/virt-manager/default.nix   | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
index 9bc2bc3db08e..852831f55aa9 100644
--- a/pkgs/applications/virtualization/virt-manager/default.nix
+++ b/pkgs/applications/virtualization/virt-manager/default.nix
@@ -1,8 +1,9 @@
 { stdenv, fetchurl, python2Packages, intltool, file
-, wrapGAppsHook, virtinst, gtkvnc, vte, avahi, dconf
+, wrapGAppsHook, gtkvnc, vte, avahi, dconf
 , gobjectIntrospection, libvirt-glib, system-libvirt
 , gsettings_desktop_schemas, glib, libosinfo, gnome3
 , spiceSupport ? true, spice_gtk ? null
+, openstackSupport ? false, virtinst
 }:
 
 with stdenv.lib;
@@ -20,20 +21,24 @@ python2Packages.buildPythonApplication rec {
   nativeBuildInputs = [ wrapGAppsHook intltool file ];
 
   buildInputs =
-    [ libvirt-glib vte virtinst dconf gtkvnc gnome3.defaultIconTheme avahi
+    [ libvirt-glib vte dconf gtkvnc gnome3.defaultIconTheme avahi
       gsettings_desktop_schemas libosinfo
-    ] ++ optional spiceSupport spice_gtk;
+    ]
+    ++ optional spiceSupport spice_gtk
+    ++ optional openstackSupport virtinst;
 
   propagatedBuildInputs = with python2Packages;
     [ eventlet greenlet gflags netaddr carrot routes PasteDeploy
-      m2crypto ipy twisted distutils_extra simplejson glanceclient
+      m2crypto ipy twisted distutils_extra simplejson
       cheetah lockfile httplib2 urlgrabber pyGtkGlade dbus-python
-      pygobject3 ipaddr mox libvirt libxml2
-    ];
+      pygobject3 ipaddr mox libvirt libxml2 requests
+    ]
+    ++ optional openstackSupport glanceclient;
 
   patchPhase = ''
-    sed -i 's|/usr/share/libvirt/cpu_map.xml|${system-libvirt}/share/libvirt/cpu_map.xml|g' virtinst/capabilities.py
     sed -i "/'install_egg_info'/d" setup.py
+  '' + optionalString openstackSupport ''
+    sed -i 's|/usr/share/libvirt/cpu_map.xml|${system-libvirt}/share/libvirt/cpu_map.xml|g' virtinst/capabilities.py
   '';
 
   postConfigure = ''
