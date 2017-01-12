From: "Johannes Bornhold" <johannes@bornhold.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Do not trim trailing whitespace in patch files
Date: Thu, 12 Jan 2017 22:49:11 +0000
Message-ID: <21844.patch.da563e5773be@nixpkgs.nixlore.dev>
In-Reply-To: <21844@nixpkgs.nixlore.dev>
References: <21844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21844/commits/da563e5773be82c56d8ad2855f49b299c21aa2d1
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .editorconfig | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/.editorconfig b/.editorconfig
index 969e613536b4..7b40ff1ff568 100644
--- a/.editorconfig
+++ b/.editorconfig
@@ -22,3 +22,7 @@ indent_size = 2
 [*.{sh,py,pl}]
 indent_style = space
 indent_size = 4
+
+# Match diffs, avoid to trim trailing whitespace
+[*.{diff,patch}]
+trim_trailing_whitespace = false
