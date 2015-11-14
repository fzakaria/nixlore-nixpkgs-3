From: "Wei-Ming Yang" <rick68@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update deprecated.nix
Date: Sat, 14 Nov 2015 19:42:14 +0000
Message-ID: <11025.patch.8b78f17f5fe4@nixpkgs.nixlore.dev>
In-Reply-To: <11025@nixpkgs.nixlore.dev>
References: <11025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11025/commits/8b78f17f5fe41482e3b0d98d5d337ea56bc11121
X-GitHub-Login: rick68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix a typo
---
 lib/deprecated.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/deprecated.nix b/lib/deprecated.nix
index 3646f9e032a1..3729197f48bc 100644
--- a/lib/deprecated.nix
+++ b/lib/deprecated.nix
@@ -411,7 +411,7 @@ rec {
   nixType = x:
       if isAttrs x then
           if x ? outPath then "derivation"
-          else "aattrs"
+          else "attrs"
       else if isFunction x then "function"
       else if isList x then "list"
       else if x == true then "bool"
