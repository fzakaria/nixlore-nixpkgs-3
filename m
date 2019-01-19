From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Patch gobjectIntrospection to use GI_GIR_PATH
Date: Sat, 19 Jan 2019 13:46:14 +0000
Message-ID: <32790.c455781591@nixpkgs.nixlore.dev>
In-Reply-To: <32790@nixpkgs.nixlore.dev>
References: <32790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32790#issuecomment-455781591
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not really sure if it is worth it 

```patch
--- a/girepository/girparser.c
+++ b/girepository/girparser.c
@@ -55,6 +55,8 @@
     NULL)
 #endif
 
+static  gchar **gir_path_dirs = NULL;
+
 struct _GIrParser
 {
   gchar **includes;
@@ -275,15 +277,41 @@
   NULL,
 };
 
+const gchar * const * 
+get_gir_dirs_from_env (void)
+{
+  gchar **data_dir_vector;
+
+  if (!gir_path_dirs)
+    {
+      gchar *gir_dirs = (gchar *) g_getenv ("GI_GIR_PATH");
+
+      if (!gir_dirs)
+        gir_dirs = "";
+
+      data_dir_vector = g_strsplit (gir_dirs, G_SEARCHPATH_SEPARATOR_S, 0);
+
+      gir_path_dirs = data_dir_vector;
+    }
+  else
+    {
+      data_dir_vector = gir_path_dirs;
+    }
+
+  return (const gchar * const *) data_dir_vector;
+}
+
 static char *
 locate_gir (GIrParser  *parser,
 	    const char *girname)
 {
   const gchar *const *datadirs;
+  const gchar *const *gir_path_dirs;
   const gchar *const *dir;
   char *path = NULL;
 
   datadirs = g_get_system_data_dirs ();
+  gir_path_dirs = get_gir_dirs_from_env ();
 
   if (parser->includes != NULL)
     {
@@ -296,6 +324,14 @@
 	  path = NULL;
 	}
     }
+  for (dir = gir_path_dirs; *dir; dir++)
+    {
+      path = g_build_filename (*dir, girname, NULL);
+      if (g_file_test (path, G_FILE_TEST_EXISTS | G_FILE_TEST_IS_REGULAR))
+        return path;
+      g_free (path);
+      path = NULL;
+    }
   for (dir = datadirs; *dir; dir++)
     {
       path = g_build_filename (*dir, GIR_SUFFIX, girname, NULL);
@@ -2714,7 +2750,7 @@
 
   if (girpath == NULL)
     {
-      g_printerr ("Could not find GIR file '%s'; check XDG_DATA_DIRS or use --includedir\n",
+      g_printerr ("Could not find GIR file '%s'; check XDG_DATA_DIRS, GI_GIR_PATH or use --includedir\n",
 		   girname);
       g_free (girname);
       return FALSE;
--- a/giscanner/transformer.py
+++ b/giscanner/transformer.py
@@ -191,6 +191,7 @@
 
     def _find_include(self, include):
         searchdirs = self._includepaths[:]
+        searchdirs += [x for x in os.environ.get('GI_GIR_PATH', '').split(os.pathsep)]
         for path in self._get_gi_data_dirs():
             searchdirs.append(os.path.join(path, 'gir-1.0'))
         searchdirs.append(os.path.join(DATADIR, 'gir-1.0'))
```
