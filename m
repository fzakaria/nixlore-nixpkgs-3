From: "Vladimir Kirillov" <proger@wilab.org.ua>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amazonsl is unfree-redistributable (section 3.3 is a field-of-use restriction)
Date: Wed, 05 Nov 2014 13:50:02 +0000
Message-ID: <4846.patch.c71519bdac85@nixpkgs.nixlore.dev>
In-Reply-To: <4846@nixpkgs.nixlore.dev>
References: <4846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4846/commits/c71519bdac85580311bca020947434f751c01167
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index ed1b1469ae99..43dab6893e39 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -21,11 +21,7 @@ rec {
     inherit (agpl3) url;
   };
 
-  amazonsl = {
-    shortName = "asl";
-    fullName = "Amazon Software License";
-    url = http://aws.amazon.com/asl/;
-  };
+  amazonsl = unfreeRedistributable;
 
   amd = {
     shortName = "amd";
