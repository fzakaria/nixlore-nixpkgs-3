From: "Jonathan Glines" <auntieNeo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] Oops, removed a printf debug line we don't need.
Date: Mon, 09 Jun 2014 05:33:46 +0000
Message-ID: <2876.patch.b690f36d6f92@nixpkgs.nixlore.dev>
In-Reply-To: <2876@nixpkgs.nixlore.dev>
References: <2876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2876/commits/b690f36d6f92c47303b80f9c887ac79923be4f1c
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/typespeed/default.nix              |  2 +-
 .../typespeed/typespeed-config-in-home.patch  | 19 ++++---------------
 2 files changed, 5 insertions(+), 16 deletions(-)

diff --git a/pkgs/games/typespeed/default.nix b/pkgs/games/typespeed/default.nix
index 57fd8f7dfc52..24ace16adc7a 100644
--- a/pkgs/games/typespeed/default.nix
+++ b/pkgs/games/typespeed/default.nix
@@ -15,6 +15,6 @@ stdenv.mkDerivation {
   meta = {
     description = "A curses based typing game.";
     homepage = http://typespeed.sourceforge.net/;
-    license = "GLPv2";
+    license = "GPLv2";
   };
 }
diff --git a/pkgs/games/typespeed/typespeed-config-in-home.patch b/pkgs/games/typespeed/typespeed-config-in-home.patch
index 52d9338775b0..fe313a4392ed 100644
--- a/pkgs/games/typespeed/typespeed-config-in-home.patch
+++ b/pkgs/games/typespeed/typespeed-config-in-home.patch
@@ -1,5 +1,5 @@
 diff --git a/src/file.c b/src/file.c
-index d1d1982..dc679a2 100644
+index d1d1982..1655f6f 100644
 --- a/src/file.c
 +++ b/src/file.c
 @@ -125,6 +125,8 @@ int			 hcompar(const void *, const void *);
@@ -11,18 +11,7 @@ index d1d1982..dc679a2 100644
  static void		 readfile(char *, int);
  static void		 setoptions(char *, char *, int);
  
-@@ -1071,7 +1073,10 @@ parseline(char *line, char **option, char **value)
- 	 * let's drop it completely.
- 	 */
- 	if ((p = strchr(line, '\n')) == NULL)
-+	{
-+		printf("yes, we died here\n");
- 		return 1;
-+	}
- 	*p = '\0';
- 	if ((p = strchr(line, '\r')) != NULL)
- 		*p = '\0';
-@@ -1125,7 +1130,7 @@ void
+@@ -1125,7 +1127,7 @@ void
  readconfig(void)
  {
  	char *envhome;
@@ -31,7 +20,7 @@ index d1d1982..dc679a2 100644
  	struct stat sb;
  
  	if (xsnprintf(ruledir, sizeof(ruledir), "%s", RULEDIR)) {
-@@ -1140,18 +1145,33 @@ readconfig(void)
+@@ -1140,18 +1142,33 @@ readconfig(void)
  	readfile(CONFIGFILE, 1);
  
  	if ((envhome = getenv("HOME")) == NULL)
@@ -73,7 +62,7 @@ index d1d1982..dc679a2 100644
  
  	/*
  	 * Open a user writable high score.
-@@ -1159,14 +1179,48 @@ readconfig(void)
+@@ -1159,14 +1176,48 @@ readconfig(void)
  	 * file. Protect system-wide high score file with group
  	 * write permissions: privileged gid already dropped.
  	 */
