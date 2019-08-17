From: "Benjamin Esham" <benjamin@esham.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] weechatScripts.text-item: init at 0.9
Date: Sat, 17 Aug 2019 19:13:00 +0000
Message-ID: <66786.patch.9fc9c58df6a6@nixpkgs.nixlore.dev>
In-Reply-To: <66786@nixpkgs.nixlore.dev>
References: <66786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66786/commits/9fc9c58df6a634b86995ead1a6c3ffeee0a365ba
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/irc/weechat/scripts/default.nix |  2 ++
 .../irc/weechat/scripts/text-item/default.nix  | 18 ++++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/applications/networking/irc/weechat/scripts/text-item/default.nix

diff --git a/pkgs/applications/networking/irc/weechat/scripts/default.nix b/pkgs/applications/networking/irc/weechat/scripts/default.nix
index c115cf54c9be..284a61325499 100644
--- a/pkgs/applications/networking/irc/weechat/scripts/default.nix
+++ b/pkgs/applications/networking/irc/weechat/scripts/default.nix
@@ -3,6 +3,8 @@
 {
   autojoin = callPackage ./autojoin { };
 
+  text-item = callPackage ./text-item { };
+
   wee-slack = callPackage ./wee-slack { };
 
   weechat-autosort = callPackage ./weechat-autosort { };
diff --git a/pkgs/applications/networking/irc/weechat/scripts/text-item/default.nix b/pkgs/applications/networking/irc/weechat/scripts/text-item/default.nix
new file mode 100644
index 000000000000..fc78100fc4b7
--- /dev/null
+++ b/pkgs/applications/networking/irc/weechat/scripts/text-item/default.nix
@@ -0,0 +1,18 @@
+{ lib, callPackage }:
+
+callPackage ../mk-weechat-script.nix {} {
+  pname = "text-item";
+  version = "0.9";
+
+  filename = "text_item.py";
+
+  repoRev = "5a87f03a37764cb1d87ab09463b4986cb1b82d8b";
+  repoSha256 = "1yqbf59q8fxd44v5hv519si4kr3y3hhd5nvrsay7ljfjqm0rpwp4";
+
+  meta = with lib; {
+    homepage = "https://weechat.org/scripts/source/text_item.py.html/";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ bdesham ];
+    description = "A WeeChat script to add plain-text bar items";
+  };
+}
