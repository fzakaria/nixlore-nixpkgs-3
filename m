From: "Robert Pearce" <me@robertwpearce.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] renamed validPath to sanitizedPath
Date: Mon, 23 Mar 2020 15:55:56 +0000
Message-ID: <83223.patch.be7b101983eb@nixpkgs.nixlore.dev>
In-Reply-To: <83223@nixpkgs.nixlore.dev>
References: <83223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83223/commits/be7b101983eb45d7f0f4776b314b3a0a6956ab72
X-GitHub-Login: rpearce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 093881c5cdac..1c32726d3a82 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -702,7 +702,7 @@ rec {
       unsafeChars = stringToCharacters (replaceStrings safeChars safeCharsEmpty path);
       unsafeCharsEmpty = listToEmptyStrings unsafeChars;
 
-      validPath = replaceStrings unsafeChars unsafeCharsEmpty path;
+      sanitizedPath = replaceStrings unsafeChars unsafeCharsEmpty path;
     in
-      "${safePrefix}${validPath}";
+      "${safePrefix}${sanitizedPath}";
 }
