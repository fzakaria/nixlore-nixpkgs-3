From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tecnoballz: store high scores in the data directory, fix saving settings
Date: Mon, 21 Dec 2026 12:11:49 +0000
Message-ID: <605486.patch.0d3a680b90e2@nixpkgs.nixlore.dev>
In-Reply-To: <605486@nixpkgs.nixlore.dev>
References: <605486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605486/commits/0d3a680b90e24c3243710bec09a2be0cd7445a9d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/te/tecnoballz/package.nix        |   5 +-
 .../te/tecnoballz/scores-in-config-dir.patch  |  65 ------
 pkgs/by-name/te/tecnoballz/xdg-dirs.patch     | 217 ++++++++++++++++++
 3 files changed, 221 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/by-name/te/tecnoballz/scores-in-config-dir.patch
 create mode 100644 pkgs/by-name/te/tecnoballz/xdg-dirs.patch

diff --git a/pkgs/by-name/te/tecnoballz/package.nix b/pkgs/by-name/te/tecnoballz/package.nix
index 65d6476b4e34..11a45f1638c0 100644
--- a/pkgs/by-name/te/tecnoballz/package.nix
+++ b/pkgs/by-name/te/tecnoballz/package.nix
@@ -53,7 +53,10 @@ stdenv.mkDerivation (finalAttrs: {
     tinyxml
   ];
 
-  patches = [ ./scores-in-config-dir.patch ];
+  patches = [
+    # https://github.com/brunonymous/tecnoballz/pull/4
+    ./xdg-dirs.patch
+  ];
 
   # The data directory src/TecnoballZ clashes with the tecnoballz binary on
   # case-insensitive file systems, so build it under another name
diff --git a/pkgs/by-name/te/tecnoballz/scores-in-config-dir.patch b/pkgs/by-name/te/tecnoballz/scores-in-config-dir.patch
deleted file mode 100644
index c63b136d842f..000000000000
--- a/pkgs/by-name/te/tecnoballz/scores-in-config-dir.patch
+++ /dev/null
@@ -1,65 +0,0 @@
-Keep the high scores next to the config file, in ~/.config/tlk-games,
-instead of the compiled-in /var/games path, which needs a setgid games group.
-
-diff --git a/include/configfile.h b/include/configfile.h
-index 8c60b25..c29077c 100644
---- a/include/configfile.h
-+++ b/include/configfile.h
-@@ -73,6 +73,7 @@ private:
-   static char stringname[7];
-   std::string conf_filename; 
-   std::string conf_dirname; 
-+  std::string scores_filename;
-   //char config_dir[512];
-   //char configname[512];
-   char thePlayer1[7];
-@@ -94,6 +95,7 @@ public:
-   const char *get_player_name (Uint32 playernum);
-   void set_player_name (Uint32 playernum, const char *name);
-   const char * get_language ();
-+  const char * get_scores_filename ();
- 
- private:
-   bool check_and_create_dir ();
-diff --git a/src/configfile.cc b/src/configfile.cc
-index ad130a6..5e54a3a 100644
---- a/src/configfile.cc
-+++ b/src/configfile.cc
-@@ -178,6 +178,17 @@ configfile::get_fullpathname ()
-       conf_dirname += "/.config/" + CONF_DIR_NAME;
-     }
-   conf_filename += conf_dirname + "/" + CONF_FILENAME;
-+  scores_filename = conf_dirname + "/tecnoballz.hi";
-+}
-+
-+/**
-+ * Return the full path of the high scores file, next to the config file
-+ */
-+const char *
-+configfile::get_scores_filename ()
-+{
-+  get_fullpathname ();
-+  return scores_filename.c_str ();
- }
- 
- /**
-diff --git a/src/handler_resources.cc b/src/handler_resources.cc
-index ff87b9b..a34d03f 100644
---- a/src/handler_resources.cc
-+++ b/src/handler_resources.cc
-@@ -803,6 +803,7 @@ char *
- handler_resources::load_high_score_file ()
- {
-   char* filedata = NULL;
-+  const char *fnamescore = config_file->get_scores_filename ();
-   try
-     {
-       filedata = load_file (fnamescore, &last_filesize_loaded);
-@@ -826,6 +827,7 @@ handler_resources::save_high_score_file (char *buffer, Uint32 size)
- {
-   size_t left;
-   ssize_t bytes_written;
-+  const char *fnamescore = config_file->get_scores_filename ();
-   /* set umask so that files are group-writable */
-   umask (0002);
-   Sint32 fhand = open (fnamescore, O_WRONLY | O_CREAT, 00666);
diff --git a/pkgs/by-name/te/tecnoballz/xdg-dirs.patch b/pkgs/by-name/te/tecnoballz/xdg-dirs.patch
new file mode 100644
index 000000000000..8c9f7e098af7
--- /dev/null
+++ b/pkgs/by-name/te/tecnoballz/xdg-dirs.patch
@@ -0,0 +1,217 @@
+From 902c7bcddd292c0f054e072d7bd07cd0facde8c8 Mon Sep 17 00:00:00 2001
+From: Rafael Ieda <git@ieda.me>
+Date: Mon, 21 Dec 2026 08:17:48 -0300
+Subject: [PATCH] Store high scores in the XDG data directory when the shared
+ file is unavailable
+
+Assisted-by: Claude Code (claude-opus-5-5)
+---
+ include/configfile.h        |  3 +++
+ include/handler_resources.h |  1 +
+ src/configfile.cc           | 48 +++++++++++++++++++++++++++++++++++--
+ src/handler_resources.cc    | 32 ++++++++++++++++++++-----
+ 4 files changed, 76 insertions(+), 8 deletions(-)
+
+diff --git a/include/configfile.h b/include/configfile.h
+index 8c60b25..46ad0fa 100644
+--- a/include/configfile.h
++++ b/include/configfile.h
+@@ -73,6 +73,7 @@ private:
+   static char stringname[7];
+   std::string conf_filename; 
+   std::string conf_dirname; 
++  std::string scores_filename;
+   //char config_dir[512];
+   //char configname[512];
+   char thePlayer1[7];
+@@ -94,9 +95,11 @@ public:
+   const char *get_player_name (Uint32 playernum);
+   void set_player_name (Uint32 playernum, const char *name);
+   const char * get_language ();
++  const char * get_user_scores_filename ();
+ 
+ private:
+   bool check_and_create_dir ();
++  static void create_dirs (const std::string &dirname);
+   void resetvalue ();
+   FILE *fopen_data (const char *rel_filename, const char *mode);
+   void get_fullpathname ();
+diff --git a/include/handler_resources.h b/include/handler_resources.h
+index 47814e1..81d364d 100644
+--- a/include/handler_resources.h
++++ b/include/handler_resources.h
+@@ -123,6 +123,7 @@ class handler_resources:public virtual tecnoballz
+     char *loadfile_with_lang (const char *const filename, Uint32 * const fsize);
+     char *load_file (const char *fname);
+     char *load_file (const char *fname, Uint32 * fsize);
++    const char *get_scores_filename ();
+     void set_filesize_loaded (Uint32 size);
+   };
+ 
+diff --git a/src/configfile.cc b/src/configfile.cc
+index ad130a6..d9884d4 100644
+--- a/src/configfile.cc
++++ b/src/configfile.cc
+@@ -135,7 +135,7 @@ bool configfile::check_and_create_dir ()
+ #ifdef _WIN32
+   /* opendir don't exist on windows
+    * create directory if not exist */
+-  MKDIR (conf_dirname.c_str (), S_IRWXU);
++  create_dirs (conf_dirname);
+ #else
+   /* test and create .tlkgames */
+   DIR* dp = opendir (conf_dirname.c_str ());
+@@ -144,7 +144,7 @@ bool configfile::check_and_create_dir ()
+       fprintf (stderr, "couldn't find/open config directory '%s'\n",
+                conf_dirname.c_str ());
+       fprintf (stderr, "attempting to create it... ");
+-      MKDIR (conf_dirname.c_str (), S_IRWXU);
++      create_dirs (conf_dirname);
+       dp = opendir (conf_dirname.c_str ());
+       if (!dp)
+         {
+@@ -157,6 +157,22 @@ bool configfile::check_and_create_dir ()
+   return true;
+ }
+ 
++/**
++ * Create a directory and each of its missing parent directories
++ * @param dirname path of the directory
++ */
++void
++configfile::create_dirs (const std::string &dirname)
++{
++  size_t pos = 0;
++  do
++    {
++      pos = dirname.find ('/', pos + 1);
++      MKDIR (dirname.substr (0, pos).c_str (), S_IRWXU);
++    }
++  while (pos != std::string::npos);
++}
++
+ /**
+  * Built the full path of the configuration file.
+  */
+@@ -180,6 +196,34 @@ configfile::get_fullpathname ()
+   conf_filename += conf_dirname + "/" + CONF_FILENAME;
+ }
+ 
++/**
++ * Return the full path of the user's high scores file in
++ * "$XDG_DATA_HOME/tlk-games/tecnoballz.hi" and create its directory
++ */
++const char *
++configfile::get_user_scores_filename ()
++{
++  if (!scores_filename.empty ())
++    {
++      return scores_filename.c_str ();
++    }
++  std::string dirname;
++  const char *data_home = getenv ("XDG_DATA_HOME");
++  if (data_home != NULL && data_home[0] == '/')
++    {
++      dirname = data_home;
++    }
++  else
++    {
++      dirname = (getenv ("HOME") ? getenv ("HOME") : ".");
++      dirname += "/.local/share";
++    }
++  dirname += "/" + CONF_DIR_NAME;
++  create_dirs (dirname);
++  scores_filename = dirname + "/tecnoballz.hi";
++  return scores_filename.c_str ();
++}
++
+ /**
+  * Load configuration file in "~/.tlkgames/tecnoballz.conf"
+  */
+diff --git a/src/handler_resources.cc b/src/handler_resources.cc
+index ff87b9b..c2ccd14 100644
+--- a/src/handler_resources.cc
++++ b/src/handler_resources.cc
+@@ -796,6 +796,24 @@ handler_resources::load_sinus ()
+ #endif
+ }
+ 
++/**
++ * Return the shared high scores file if it can be opened for reading and
++ * writing, otherwise the high scores file in the user's data directory.
++ * open() rather than access(), so that a setgid binary is checked with its
++ * effective group
++ */
++const char *
++handler_resources::get_scores_filename ()
++{
++  Sint32 fhand = open (fnamescore, O_RDWR);
++  if (fhand != -1)
++    {
++      close (fhand);
++      return fnamescore;
++    }
++  return config_file->get_user_scores_filename ();
++}
++
+ /**
+  * load scores table
+  */
+@@ -803,9 +821,10 @@ char *
+ handler_resources::load_high_score_file ()
+ {
+   char* filedata = NULL;
++  const char *filename = get_scores_filename ();
+   try
+     {
+-      filedata = load_file (fnamescore, &last_filesize_loaded);
++      filedata = load_file (filename, &last_filesize_loaded);
+     }
+   catch (...)
+     {
+@@ -826,14 +845,15 @@ handler_resources::save_high_score_file (char *buffer, Uint32 size)
+ {
+   size_t left;
+   ssize_t bytes_written;
++  const char *filename = get_scores_filename ();
+   /* set umask so that files are group-writable */
+   umask (0002);
+-  Sint32 fhand = open (fnamescore, O_WRONLY | O_CREAT, 00666);
++  Sint32 fhand = open (filename, O_WRONLY | O_CREAT, 00666);
+   if (fhand == -1)
+     {
+       fprintf (stderr,
+                "handler_resources::save_high_score_file(): file:%s / error:%s\n",
+-               fnamescore, strerror (errno));
++               filename, strerror (errno));
+     }
+   left = size;
+   while (left > 0)
+@@ -842,7 +862,7 @@ handler_resources::save_high_score_file (char *buffer, Uint32 size)
+       if (bytes_written == -1)
+         {
+           std::cerr << "(!)handler_resources::save_high_score_file():" <<
+-             " filename: " << fnamescore << "; error: " << strerror (errno) << std::endl;  
++             " filename: " << filename << "; error: " << strerror (errno) << std::endl;  
+           close (fhand);
+           return;
+         }
+@@ -852,13 +872,13 @@ handler_resources::save_high_score_file (char *buffer, Uint32 size)
+     {
+       fprintf (stderr,
+                "handler_resources::save_high_score_file(): file:%s / error:%s\n",
+-               fnamescore, strerror (errno));
++               filename, strerror (errno));
+     }
+   else
+     {
+       if (is_verbose)
+         fprintf (stdout, "handler_resources::save_high_score_file(): "
+-                 "file:%s size:%i\n", fnamescore, size);
++                 "file:%s size:%i\n", filename, size);
+     }
+ }
+ 
+-- 
+2.56.1
+
