From: "Claudio Bley" <cbley@exa-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] ntopng: Add patch to fix login issue
Date: Tue, 05 Nov 2019 22:08:07 +0000
Message-ID: <72862.patch.2bfcc7277065@nixpkgs.nixlore.dev>
In-Reply-To: <72862@nixpkgs.nixlore.dev>
References: <72862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72862/commits/2bfcc72770656f829c5a3f0aeb5782492fce6e81
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ntopng/0002-fix-cookie-match-issue.patch  | 39 +++++++++++++++++++
 pkgs/tools/networking/ntopng/default.nix      |  1 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/tools/networking/ntopng/0002-fix-cookie-match-issue.patch

diff --git a/pkgs/tools/networking/ntopng/0002-fix-cookie-match-issue.patch b/pkgs/tools/networking/ntopng/0002-fix-cookie-match-issue.patch
new file mode 100644
index 000000000000..7763906fbc65
--- /dev/null
+++ b/pkgs/tools/networking/ntopng/0002-fix-cookie-match-issue.patch
@@ -0,0 +1,39 @@
+commit 07702712187347ef448a14647d051c223755b4cd
+Author: emanuele-f <faranda@ntop.org>
+Date:   Mon May 27 14:35:45 2019 +0200
+
+    Fix cookie name overmatch leading to login issues
+    
+    Cookies ending in "session" (e.g. "grafana_session") were matched as session cookies, invalidating the ntopng session
+
+diff --git a/third-party/mongoose/mongoose.c b/third-party/mongoose/mongoose.c
+index 6385b3bba..fbc19ff4a 100644
+--- a/third-party/mongoose/mongoose.c
++++ b/third-party/mongoose/mongoose.c
+@@ -1870,21 +1870,21 @@ int mg_get_var(const char *data, size_t data_len, const char *name,
+ 
+ int mg_get_cookie(const struct mg_connection *conn, const char *cookie_name,
+ 		  char *dst, size_t dst_size) {
+-  const char *s, *p, *end;
++  const char *s, *p, *end, *start;
+   int name_len, len = -1;
+ 
+   if (dst == NULL || dst_size == 0) {
+     len = -2;
+-  } else if (cookie_name == NULL || (s = mg_get_header(conn, "Cookie")) == NULL) {
++  } else if (cookie_name == NULL || (start = mg_get_header(conn, "Cookie")) == NULL) {
+     len = -1;
+     dst[0] = '\0';
+   } else {
+     name_len = (int) strlen(cookie_name);
+-    end = s + strlen(s);
++    end = start + strlen(start);
+     dst[0] = '\0';
+ 
+-    for (; (s = strstr(s, cookie_name)) != NULL; s += name_len) {
+-      if (s[name_len] == '=') {
++    for (s = start; (s = strstr(s, cookie_name)) != NULL; s += name_len) {
++      if ((s[name_len] == '=') && ((s == start) || (s[-1] == ' ') || (s[-1] == ';'))) {
+ 	s += name_len + 1;
+ 	if ((p = strchr(s, ' ')) == NULL)
+ 	  p = end;
diff --git a/pkgs/tools/networking/ntopng/default.nix b/pkgs/tools/networking/ntopng/default.nix
index 2142e8b4fd6a..41a4f4b0d674 100644
--- a/pkgs/tools/networking/ntopng/default.nix
+++ b/pkgs/tools/networking/ntopng/default.nix
@@ -31,6 +31,7 @@ in stdenv.mkDerivation rec {
 
   patches = [
     ./0001-Undo-weird-modification-of-data_dir.patch
+    ./0002-fix-cookie-match-issue.patch
   ];
 
   buildInputs = [ libpcap/* gnutls libgcrypt*/ libxml2 libmaxminddb glib geoip geolite-legacy
