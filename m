From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] update znc todo and test config.nix
Date: Mon, 04 Jun 2018 22:57:11 +0000
Message-ID: <41467.patch.fbbd1eb94789@nixpkgs.nixlore.dev>
In-Reply-To: <41467@nixpkgs.nixlore.dev>
References: <41467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41467/commits/fbbd1eb94789a3574a0981221d6fab5448a93467
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 config.nix  | 5 ++++-
 zncTodo.org | 6 ++++--
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/config.nix b/config.nix
index 34b44ed05b3b..f9594fda8312 100644
--- a/config.nix
+++ b/config.nix
@@ -4,14 +4,17 @@
   ];
   environment.systemPackages = with pkgs; [
     vim
+    weechat
   ];
+  services.nixosManual.enable = true;
+  documentation.enable = true;
   i18n.consoleUseXkbConfig = true;
   services.xserver.xkbVariant = "dvp";
   users.users.root.password = "root";
   services.znc = {
     enable = true;
-
     mutable = false;
+
     confOptions.passBlock = ''
       <Pass password>
         Method = sha256
diff --git a/zncTodo.org b/zncTodo.org
index a8f1311210a7..3ea55c10fbe2 100644
--- a/zncTodo.org
+++ b/zncTodo.org
@@ -1,7 +1,9 @@
-- Maybe detach old config style from new one? Would clean up stuff
-- Certainly move all old config style definitions into their own file, the current file is too big
+[x] Maybe detach old config style from new one? Would clean up stuff
+[x] Certainly move all old config style definitions into their own file, the current file is too big
 - znc modules: make them declare which type they are (combination of global/user/network) then use that info to check whether the settings are valid. Automatically add them to the znc modules when they are used somewhere. No more stringly types module adding (the current modules already declare their name already which is nice).
 - Maybe change the type of the semantic config file to something that checks for more properties and adds some convenience functions. E.g. with the current semantic config you have to specify the server as a string of servername, optional "+" if ssl, the server port and the password. Could be made into an option set with these properties instead.
+- Does lower/upper case config work?
+- Add warnings and assertions that do some checks on the semantic config. Such as a warning when no listeners are configured, assertion that a pass block is defined for each user.
 
 
 More advanced stuff:
