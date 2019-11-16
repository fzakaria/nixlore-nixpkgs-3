From: "tilpner" <till@hoeppner.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weechatScripts: recurseIntoAttrs
Date: Sat, 16 Nov 2019 12:54:29 +0000
Message-ID: <73495.patch.54816ec95901@nixpkgs.nixlore.dev>
In-Reply-To: <73495@nixpkgs.nixlore.dev>
References: <73495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73495/commits/54816ec9590193e01208a4a20d617ff049877101
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 914c4a013656..d7cd322e0825 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21762,7 +21762,7 @@ in
 
   weechat = wrapWeechat weechat-unwrapped { };
 
-  weechatScripts = dontRecurseIntoAttrs (callPackage ../applications/networking/irc/weechat/scripts { });
+  weechatScripts = recurseIntoAttrs (callPackage ../applications/networking/irc/weechat/scripts { });
 
   westonLite = weston.override {
     pango = null;
