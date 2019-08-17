From: "Benjamin Esham" <benjamin@esham.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] weechatScripts.autojoin: init at 0.3.1
Date: Sat, 17 Aug 2019 19:12:59 +0000
Message-ID: <66786.patch.1e78f8b0b362@nixpkgs.nixlore.dev>
In-Reply-To: <66786@nixpkgs.nixlore.dev>
References: <66786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66786/commits/1e78f8b0b36275e1862e12df07968d36d5465ebf
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../irc/weechat/scripts/autojoin/default.nix   | 18 ++++++++++++++++++
 .../networking/irc/weechat/scripts/default.nix |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/applications/networking/irc/weechat/scripts/autojoin/default.nix

diff --git a/pkgs/applications/networking/irc/weechat/scripts/autojoin/default.nix b/pkgs/applications/networking/irc/weechat/scripts/autojoin/default.nix
new file mode 100644
index 000000000000..900584dbbe0a
--- /dev/null
+++ b/pkgs/applications/networking/irc/weechat/scripts/autojoin/default.nix
@@ -0,0 +1,18 @@
+{ lib, callPackage }:
+
+callPackage ../mk-weechat-script.nix {} {
+  pname = "autojoin";
+  version = "0.3.1";
+
+  filename = "autojoin.py";
+
+  repoRev = "e19ddd3558ac74f695bacf420a6efddc5e3c54bd";
+  repoSha256 = "044zciaf81bi4y69ayji34i9ncqbxk9drijsiz2qa8lxxmp7qqac";
+
+  meta = with lib; {
+    homepage = "https://weechat.org/scripts/source/autojoin.py.html/";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ bdesham ];
+    description = "A WeeChat script to automatically rejoin the current channels";
+  };
+}
diff --git a/pkgs/applications/networking/irc/weechat/scripts/default.nix b/pkgs/applications/networking/irc/weechat/scripts/default.nix
index 99761859d82d..c115cf54c9be 100644
--- a/pkgs/applications/networking/irc/weechat/scripts/default.nix
+++ b/pkgs/applications/networking/irc/weechat/scripts/default.nix
@@ -1,6 +1,8 @@
 { callPackage, luaPackages, python3Packages }:
 
 {
+  autojoin = callPackage ./autojoin { };
+
   wee-slack = callPackage ./wee-slack { };
 
   weechat-autosort = callPackage ./weechat-autosort { };
