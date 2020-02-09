From: "chamatht" <chamatht@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] calibre: add missing dependency
Date: Sun, 09 Feb 2020 10:03:22 +0000
Message-ID: <79608.patch.1c762a517665@nixpkgs.nixlore.dev>
In-Reply-To: <79608@nixpkgs.nixlore.dev>
References: <79608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79608/commits/1c762a5176657e7c2ea4108059bf6ccdabeac4b1
X-GitHub-Login: chamatht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds pyqtwebengine.
Without pyqtwebengine, viewing ebooks yeild the error
 "ImportError: No module named QtWebEngineCore".
---
 pkgs/applications/misc/calibre/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
index fd86f21dff0d..fae0588e084b 100644
--- a/pkgs/applications/misc/calibre/default.nix
+++ b/pkgs/applications/misc/calibre/default.nix
@@ -99,6 +99,7 @@ mkDerivation rec {
       msgpack
       beautifulsoup4
       html2text
+      pyqtwebengine
       # the following are distributed with calibre, but we use upstream instead
       odfpy
     ]
