From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hardinfo2: 2.3.1 -> 2.3.7
Date: Sun, 27 Dec 2026 10:37:03 +0000
Message-ID: <607989.patch.9c56dca6a361@nixpkgs.nixlore.dev>
In-Reply-To: <607989@nixpkgs.nixlore.dev>
References: <607989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607989/commits/9c56dca6a36141bbe6ede42367a5e66d9f7a5fee
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hardinfo2/package.nix         |  4 +-
 pkgs/by-name/ha/hardinfo2/remove-update.patch | 93 +++++++++----------
 2 files changed, 44 insertions(+), 53 deletions(-)

diff --git a/pkgs/by-name/ha/hardinfo2/package.nix b/pkgs/by-name/ha/hardinfo2/package.nix
index b6ec47a69743..1ae8d6848400 100644
--- a/pkgs/by-name/ha/hardinfo2/package.nix
+++ b/pkgs/by-name/ha/hardinfo2/package.nix
@@ -56,13 +56,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hardinfo2";
-  version = "2.3.1";
+  version = "2.3.7";
 
   src = fetchFromGitHub {
     owner = "hardinfo2";
     repo = "hardinfo2";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-rrb7iwR5kd7kJSncbE+yzdG55L7IaF7919kLsl/A5pY=";
+    hash = "sha256-iUkepoQJzui374FxVgymf+/1mzzGhYNXOIzz8Ll1PzE=";
   };
 
   patches = [
diff --git a/pkgs/by-name/ha/hardinfo2/remove-update.patch b/pkgs/by-name/ha/hardinfo2/remove-update.patch
index 960e79b3fedf..2ee682d2ae44 100644
--- a/pkgs/by-name/ha/hardinfo2/remove-update.patch
+++ b/pkgs/by-name/ha/hardinfo2/remove-update.patch
@@ -1,58 +1,49 @@
-diff --git a/includes/uidefs.h b/includes/uidefs.h
-index 552fd3cb..4998f677 100644
---- a/includes/uidefs.h
-+++ b/includes/uidefs.h
-@@ -36,7 +36,6 @@ char *uidefs_str =
-     "	<menu name=\"HelpMenu\" action=\"HelpMenuAction\">"
-     "		<menuitem name=\"WebPage\" action=\"HomePageAction\" always-show-image=\"true\"/>"
-     "		<menuitem name=\"HelpPage\" action=\"HelpPageAction\" always-show-image=\"true\"/>"
--    "		<menuitem name=\"UpdatesPage\" action=\"UpdatesPageAction\" always-show-image=\"true\"/>"
-     "		<menuitem name=\"ReportBug\" action=\"ReportBugAction\" always-show-image=\"true\"/>"
-     "		<menuitem name=\"About\" action=\"AboutAction\" always-show-image=\"true\"/>"
-     "	</menu>"
-@@ -48,8 +47,6 @@ char *uidefs_str =
-   /*    "			<toolitem name=\"Copy\" action=\"CopyAction\"/>"*/
-     "			<separator/>"
-     "                   <toolitem name=\"SyncManager\" action=\"SyncManagerAction\" always-show-image=\"true\"/>"
--    "			<separator/>"
--    "                   <toolitem name=\"Update\" action=\"UpdateAction\" always-show-image=\"true\"/>"
-     "	</toolbar>"
-     "</ui>";
- 
 diff --git a/shell/menu.c b/shell/menu.c
-index 5ffd4410..04398b1d 100644
+index 8f3f9ea..b3ca1de 100644
 --- a/shell/menu.c
 +++ b/shell/menu.c
-@@ -52,11 +52,6 @@ static GtkActionEntry entries[] = {
-      N_("Send benchmark results and receive updated data from the network"),
-      G_CALLBACK(cb_sync_manager)},
+@@ -199,16 +199,6 @@ void menu_init(Shell * shell)
+     g_signal_connect(G_OBJECT(help_page), "activate", G_CALLBACK(cb_open_help_page), NULL);
+     gtk_menu_shell_append(GTK_MENU_SHELL(help_submenu), help_page);
  
--    {"UpdateAction", HI_STOCK_UPDATES,
--     N_("Update Available"), "",
--     N_("Update Available"),
--     G_CALLBACK(cb_update)},
+-    /* Update HardInfo2 */
+-    GtkWidget *update_page = gtk_image_menu_item_new_with_mnemonic(_("_Update HardInfo2"));
+-#if GTK_CHECK_VERSION(2, 16, 0)
+-    gtk_image_menu_item_set_always_show_image(GTK_IMAGE_MENU_ITEM(update_page), TRUE);
+-#endif
+-    img = icon_cache_get_image_at_size("updates.svg", size, size);
+-    gtk_image_menu_item_set_image(GTK_IMAGE_MENU_ITEM(update_page), img);
+-    g_signal_connect(G_OBJECT(update_page), "activate", G_CALLBACK(cb_open_updates_page), NULL);
+-    gtk_menu_shell_append(GTK_MENU_SHELL(help_submenu), update_page);
 -
-     //does not work correctly and value low
-     /*{"CopyAction", HI_STOCK_CLIPBOARD,
-      N_("_Copy to Clipboard"), "<control>C",
-@@ -78,11 +73,6 @@ static GtkActionEntry entries[] = {
-      NULL,
-      G_CALLBACK(cb_open_help_page)},
+     /* Report Bug */
+     GtkWidget *bug_report = gtk_image_menu_item_new_with_mnemonic(_("_Report bug"));
+ #if GTK_CHECK_VERSION(2, 16, 0)
+@@ -329,27 +319,6 @@ void menu_init(Shell * shell)
+     gtk_toolbar_insert(GTK_TOOLBAR(toolbar), GTK_TOOL_ITEM(tbtn_sync), -1);
+     gtk_widget_show_all(GTK_WIDGET(tbtn_sync));
  
--    {"UpdatesPageAction", NULL,
--     N_("_Update HardInfo2"), "",
--     NULL,
--     G_CALLBACK(cb_open_updates_page)},
+-    /* Separator */
+-    GtkToolItem *sep3 = GTK_TOOL_ITEM(gtk_separator_tool_item_new());
+-    gtk_separator_tool_item_set_draw(GTK_SEPARATOR_TOOL_ITEM(sep3), FALSE);
+-    gtk_toolbar_insert(GTK_TOOLBAR(toolbar), GTK_TOOL_ITEM(sep3), -1);
+-    gtk_widget_show_all(GTK_WIDGET(sep3));
+-
+-    /* Update button (info only, disabled) */
+-    GtkWidget *btn_update = gtk_toggle_button_new_with_label(_("Update"));
+-    img = icon_cache_get_image_at_size("updates.svg", size, size);
+-#if GTK_CHECK_VERSION(3, 6, 0)
+-    gtk_button_set_always_show_image (GTK_BUTTON (btn_update), TRUE);
+-#endif
+-    gtk_button_set_image (GTK_BUTTON (btn_update), img);
+-    GtkToolItem *tbtn_update = gtk_tool_item_new();
+-    gtk_container_add(GTK_CONTAINER(tbtn_update), btn_update);
+-    gtk_widget_set_sensitive(btn_update, FALSE);
+-    gtk_toolbar_insert(GTK_TOOLBAR(toolbar), GTK_TOOL_ITEM(tbtn_update), -1);
+-    /* Register so shell_action_set_property can show/hide it at startup */
+-    _register_action(shell, "UpdateAction", GTK_WIDGET(tbtn_update));
+-    gtk_widget_show_all(GTK_WIDGET(tbtn_update));
 -
-     {"ReportBugAction", NULL,
-      N_("_Report bug"), NULL,
-      NULL,
-@@ -237,8 +227,6 @@ void menu_init(Shell * shell)
-     gtk_image_menu_item_set_image(t,icon_cache_get_image_at_size("home.svg",size,size));
-     t=GTK_IMAGE_MENU_ITEM(gtk_ui_manager_get_widget(shell->ui_manager, "/MainMenu/HelpMenu/HelpPage"));
-     gtk_image_menu_item_set_image(t,icon_cache_get_image_at_size("help.svg",size,size));
--    t=GTK_IMAGE_MENU_ITEM(gtk_ui_manager_get_widget(shell->ui_manager, "/MainMenu/HelpMenu/UpdatesPage"));
--    gtk_image_menu_item_set_image(t,icon_cache_get_image_at_size("updates.svg",size,size));
-     t=GTK_IMAGE_MENU_ITEM(gtk_ui_manager_get_widget(shell->ui_manager, "/MainMenu/HelpMenu/ReportBug"));
-     gtk_image_menu_item_set_image(t,icon_cache_get_image_at_size("report-bug.svg",size,size));
-     t=GTK_IMAGE_MENU_ITEM(gtk_ui_manager_get_widget(shell->ui_manager, "/MainMenu/HelpMenu/About"));
+     /* Separator */
+     GtkToolItem *sep4 = GTK_TOOL_ITEM(gtk_separator_tool_item_new());
+     gtk_separator_tool_item_set_draw(GTK_SEPARATOR_TOOL_ITEM(sep4), FALSE);
