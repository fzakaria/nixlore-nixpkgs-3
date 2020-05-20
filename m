From: "Jonas" <jonascarpay@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ofono: fix incorrect plugin path check in patch Fixes #88178
Date: Wed, 20 May 2020 07:02:51 +0000
Message-ID: <88254.patch.49d6251f6b1f@nixpkgs.nixlore.dev>
In-Reply-To: <88254@nixpkgs.nixlore.dev>
References: <88254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88254/commits/49d6251f6b1fce6fdd2604c462725788515243f1
X-GitHub-Login: jonascarpay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ofono/0001-Search-connectors-in-OFONO_PLUGIN_PATH.patch     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/ofono/0001-Search-connectors-in-OFONO_PLUGIN_PATH.patch b/pkgs/tools/networking/ofono/0001-Search-connectors-in-OFONO_PLUGIN_PATH.patch
index eb97209a693e..c1174e1093a8 100644
--- a/pkgs/tools/networking/ofono/0001-Search-connectors-in-OFONO_PLUGIN_PATH.patch
+++ b/pkgs/tools/networking/ofono/0001-Search-connectors-in-OFONO_PLUGIN_PATH.patch
@@ -98,7 +98,7 @@ index 924a45ec..f05055c3 100644
 +
 +	plugin_path = g_getenv ("OFONO_PLUGIN_PATH");
 +
-+	if (!plugin_path) {
++	if (plugin_path) {
 +		gchar **plugin_path_list;
 +		gsize i;
 +
