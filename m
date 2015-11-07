From: "Wei-Ming Yang" <rick68@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update strings.nix
Date: Sat, 07 Nov 2015 23:58:00 +0000
Message-ID: <10877.patch.870380129e50@nixpkgs.nixlore.dev>
In-Reply-To: <10877@nixpkgs.nixlore.dev>
References: <10877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10877/commits/870380129e50a5a115767eb3855a55497091c078
X-GitHub-Login: rick68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix a mistake of lib.strings.addContextFrom
---
 lib/strings.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index e72bdc6d968c..41c0efb17517 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -124,7 +124,7 @@ rec {
 
 
   # Appends string context from another string.
-  addContextFrom = a: b: substring 0 0 a + b;
+  addContextFrom = a: b: a + b;
 
 
   # Cut a string with a separator and produces a list of strings which
