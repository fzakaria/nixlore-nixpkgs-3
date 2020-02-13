From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] doc: Make prompt unselectable
Date: Thu, 13 Feb 2020 11:17:00 +0000
Message-ID: <80007.patch.273f15c08e52@nixpkgs.nixlore.dev>
In-Reply-To: <80007@nixpkgs.nixlore.dev>
References: <80007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80007/commits/273f15c08e524dd96f2907a4b40bfb5c1eae8798
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weirdly, no-one seems to have noticed this was broken.

(cherry picked from commit 8334b8359590da3958f36cd0da31b28f1dcd4be1)
---
 doc/overrides.css | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/doc/overrides.css b/doc/overrides.css
index 4c7d4a31be2d..cc21645a0dda 100644
--- a/doc/overrides.css
+++ b/doc/overrides.css
@@ -7,3 +7,10 @@
 .calloutlist img {
     width: 1.5em;
 }
+
+.prompt {
+    -moz-user-select: none;
+    -webkit-user-select: none;
+    -ms-user-select: none;
+    user-select: none;
+}
