From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] znc: add config for testing
Date: Mon, 04 Jun 2018 22:57:03 +0000
Message-ID: <41467.patch.12677e712972@nixpkgs.nixlore.dev>
In-Reply-To: <41467@nixpkgs.nixlore.dev>
References: <41467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41467/commits/12677e712972a620f62d4711597d9b2d59e44fcd
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 config.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 config.nix

diff --git a/config.nix b/config.nix
new file mode 100644
index 000000000000..acf2b54ed820
--- /dev/null
+++ b/config.nix
@@ -0,0 +1,22 @@
+{ pkgs, options, ... }: {
+  imports = [
+    ./nixos/modules/profiles/minimal.nix
+  ];
+  environment.systemPackages = with pkgs; [
+    vim
+  ];
+  i18n.consoleUseXkbConfig = true;
+  services.xserver.xkbVariant = "dvp";
+  users.users.root.password = "root";
+  services.znc = {
+    enable = true;
+    mutable = false;
+    confOptions.passBlock = ''
+      <Pass password>
+        Method = sha256
+        Hash = e2ce303c7ea75c571d80d8540a8699b46535be6a085be3414947d638e48d9e93
+        Salt = l5Xryew4g*!oa(ECfX2o
+      </Pass>
+    '';
+  };
+}
