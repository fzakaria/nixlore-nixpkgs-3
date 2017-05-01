From: "Armijn Hemel" <armijn@tjaldur.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remove no longer needed patch
Date: Mon, 01 May 2017 14:24:18 +0000
Message-ID: <25392.patch.6d57c280c6ff@nixpkgs.nixlore.dev>
In-Reply-To: <25392@nixpkgs.nixlore.dev>
References: <25392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25392/commits/6d57c280c6ffde27d7fed7c86d62446491ec8bcc
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/json-c/unused-variable.patch     | 18 ------------------
 1 file changed, 18 deletions(-)
 delete mode 100644 pkgs/development/libraries/json-c/unused-variable.patch

diff --git a/pkgs/development/libraries/json-c/unused-variable.patch b/pkgs/development/libraries/json-c/unused-variable.patch
deleted file mode 100644
index 1726234c526d..000000000000
--- a/pkgs/development/libraries/json-c/unused-variable.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-See https://groups.google.com/forum/#!topic/json-c/TYodemkG338
-diff --git a/json_tokener.c b/json_tokener.c
-index 19de8ef..32bc8af 100644
---- a/json_tokener.c
-+++ b/json_tokener.c
-@@ -352,12 +352,10 @@ struct json_object* json_tokener_parse_ex(struct json_tokener *tok,
- 
-     case json_tokener_state_inf: /* aka starts with 'i' */
-       {
--	int size;
- 	int size_inf;
- 	int is_negative = 0;
- 
- 	printbuf_memappend_fast(tok->pb, &c, 1);
--	size = json_min(tok->st_pos+1, json_null_str_len);
- 	size_inf = json_min(tok->st_pos+1, json_inf_str_len);
- 	char *infbuf = tok->pb->buf;
- 	if (*infbuf == '-')
