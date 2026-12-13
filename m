From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] weechat: migrate wrapper to by-name
Date: Sun, 13 Dec 2026 15:19:22 +0000
Message-ID: <601894.patch.b5f0f3c1fbf9@nixpkgs.nixlore.dev>
In-Reply-To: <601894@nixpkgs.nixlore.dev>
References: <601894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601894/commits/b5f0f3c1fbf9d580ec7936998271cc12e7d223ee
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weechat/package.nix | 6 ++++++
 pkgs/top-level/all-packages.nix     | 2 --
 2 files changed, 6 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/we/weechat/package.nix

diff --git a/pkgs/by-name/we/weechat/package.nix b/pkgs/by-name/we/weechat/package.nix
new file mode 100644
index 000000000000..92ecf693940d
--- /dev/null
+++ b/pkgs/by-name/we/weechat/package.nix
@@ -0,0 +1,6 @@
+{
+  wrapWeechat,
+  weechat-unwrapped,
+}:
+
+wrapWeechat weechat-unwrapped { }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2513ea78bce9..e4b35bbf3bcf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8606,8 +8606,6 @@ with pkgs;
     guile = guile_3_0;
   };
 
-  weechat = wrapWeechat weechat-unwrapped { };
-
   weechatScripts = recurseIntoAttrs (callPackage ../applications/networking/irc/weechat/scripts { });
 
   westonLite = weston.override {
