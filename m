From: "Florian Jacob" <projects+git@florianjacob.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] nixos/systemd-lib: fix assertValueOneOf when value is not a string
Date: Fri, 05 Oct 2018 11:36:07 +0000
Message-ID: <47910.patch.4392ec653c9e@nixpkgs.nixlore.dev>
In-Reply-To: <47910@nixpkgs.nixlore.dev>
References: <47910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47910/commits/4392ec653c9e9b87bbd02db9c25c2d8c43742e8d
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd-lib.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd-lib.nix b/nixos/modules/system/boot/systemd-lib.nix
index 9c8d4a026b4a..68a40377ee13 100644
--- a/nixos/modules/system/boot/systemd-lib.nix
+++ b/nixos/modules/system/boot/systemd-lib.nix
@@ -63,7 +63,7 @@ in rec {
 
   assertValueOneOf = name: values: group: attr:
     optional (attr ? ${name} && !elem attr.${name} values)
-      "Systemd ${group} field `${name}' cannot have value `${attr.${name}}'.";
+      "Systemd ${group} field `${name}' cannot have value `${toString attr.${name}}'.";
 
   assertHasField = name: group: attr:
     optional (!(attr ? ${name}))
