From: "Joachim Schiele" <js@lastlog.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postfix service: description enhancement
Date: Thu, 30 Apr 2015 19:53:13 +0000
Message-ID: <7651.patch.2f97d5dabacb@nixpkgs.nixlore.dev>
In-Reply-To: <7651@nixpkgs.nixlore.dev>
References: <7651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7651/commits/2f97d5dabacbc48303579c2ff8f456ad618c45c2
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/postfix.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
index b84c63e6421d..7d1fbd8c924e 100644
--- a/nixos/modules/services/mail/postfix.nix
+++ b/nixos/modules/services/mail/postfix.nix
@@ -266,6 +266,10 @@ in
         default = "";
         description = "
           Additional entries to put verbatim into aliases file.
+          man aliases: 
+            The aliases table provides a system-wide mechanism to 
+            redirect mail for local recipients. The redirections are 
+            processed by the Postfix local(8) delivery agent. 
         ";
       };
 
@@ -303,6 +307,11 @@ in
         default = "";
         description = "
           Entries for the virtual alias map.
+          man virtual: 
+            The optional virtual alias table specifies address alias- 
+            ing for arbitrary local or non-local recipient addresses. 
+            Virtual aliasing is recursive, and is done by the Postfix 
+            cleanup(8) daemon. 
         ";
       };
 
