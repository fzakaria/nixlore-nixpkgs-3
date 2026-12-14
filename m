From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] vvmplayer: init at 2.6
Date: Mon, 14 Dec 2026 21:28:55 +0000
Message-ID: <602501.patch.f7311c2a235a@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/f7311c2a235a4e1e0599915676cc436814136977
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212855.0xsmRb7Rg-xgcCJ4e6EbCiFBP8nqe1y4kvz16sHFIXY@z>

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/vv/vvmplayer/eds3.60.patch | 26 +++++++++
 pkgs/by-name/vv/vvmplayer/package.nix   | 70 +++++++++++++++++++++++++
 2 files changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/vv/vvmplayer/eds3.60.patch
 create mode 100644 pkgs/by-name/vv/vvmplayer/package.nix

diff --git a/pkgs/by-name/vv/vvmplayer/eds3.60.patch b/pkgs/by-name/vv/vvmplayer/eds3.60.patch
new file mode 100644
index 000000000000..21ae39caaba9
--- /dev/null
+++ b/pkgs/by-name/vv/vvmplayer/eds3.60.patch
@@ -0,0 +1,26 @@
+diff --git a/src/vvmplayer-contact-provider.c b/src/vvmplayer-contact-provider.c
+index 5896b291abed..610c7bd42d2b 100644
+--- a/src/vvmplayer-contact-provider.c
++++ b/src/vvmplayer-contact-provider.c
+@@ -111,13 +111,18 @@ vvm_eds_load_contact (VvmEds       *self,
+   g_assert (E_IS_CONTACT (contact));
+ 
+   /* Only container should be freed, attribute is freed in VvmContact */
++#if EDS_CHECK_VERSION(3, 59, 1)
++  attributes = e_vcard_get_attributes_by_name (E_VCARD (contact), e_contact_field_name (field_id));
++#else
+   attributes = e_contact_get_attributes (contact, field_id);
++#endif
+ 
+   for (GSList *l = (GSList *)attributes; l != NULL; l = l->next)
+     {
++      EVCardAttribute *attr = l->data;
+       g_autofree char *value = NULL;
+ 
+-      value = e_vcard_attribute_get_value (l->data);
++      value = e_vcard_attribute_get_value (attr);
+ 
+       if (value && *value)
+         g_ptr_array_add (self->contacts_array,
+
+
diff --git a/pkgs/by-name/vv/vvmplayer/package.nix b/pkgs/by-name/vv/vvmplayer/package.nix
new file mode 100644
index 000000000000..38ad2ac2ab66
--- /dev/null
+++ b/pkgs/by-name/vv/vvmplayer/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  appstream-glib,
+  callaudiod,
+  desktop-file-utils,
+  evolution-data-server-gtk4,
+  gettext,
+  glib,
+  gst_all_1,
+  gtk4,
+  libadwaita,
+  meson,
+  ninja,
+  nix-update-script,
+  pkg-config,
+  wrapGAppsHook4,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vvmplayer";
+  version = "2.6";
+
+  src = fetchFromGitLab {
+    owner = "kop316";
+    repo = "vvmplayer";
+    tag = finalAttrs.version;
+    hash = "sha256-eSEXemihUDd3I3uxtIyfZJ5S5j9dXdv7w/D65TmNs6g=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    appstream-glib
+    desktop-file-utils
+    gettext
+    gtk4
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    callaudiod
+    evolution-data-server-gtk4
+    glib
+    gst_all_1.gst-plugins-base
+    gst_all_1.gstreamer
+    libadwaita
+  ];
+
+  patches = [
+    ./eds3.60.patch
+  ];
+
+  __structuredAttrs = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Visual Voicemail Player";
+    homepage = "https://gitlab.com/kop316/vvmplayer";
+    mainProgram = "vvmplayer";
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+  };
+})
