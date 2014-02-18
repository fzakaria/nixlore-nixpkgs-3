From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.strings: splitString, fix string comparison, use eqStrings instead
Date: Tue, 18 Feb 2014 09:29:26 +0000
Message-ID: <1774.patch.0ac11f2b585a@nixpkgs.nixlore.dev>
In-Reply-To: <1774@nixpkgs.nixlore.dev>
References: <1774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1774/commits/0ac11f2b585aceacf58bc8e2197b68f7dc7f0cdd
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index cd748f02cc63..ca145412f768 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -131,7 +131,7 @@ rec {
       sLen = stringLength s;
       lastSearch = sub sLen sepLen;
       startWithSep = startAt:
-        substring startAt sepLen s == sep;
+        eqStrings (substring startAt sepLen s) sep;
 
       recurse = index: startAt:
         let cutUntil = i: [(substring startAt (sub i startAt) s)]; in
