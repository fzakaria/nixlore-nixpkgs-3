From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc: Make prompt unselectable
Date: Tue, 14 Jan 2020 15:10:01 +0000
Message-ID: <77683.patch.8334b8359590@nixpkgs.nixlore.dev>
In-Reply-To: <77683@nixpkgs.nixlore.dev>
References: <77683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77683/commits/8334b8359590da3958f36cd0da31b28f1dcd4be1
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weirdly, no-one seems to have noticed this was broken.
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
