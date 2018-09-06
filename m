From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] default.nix: More thoroughly explain the macOS upgrade process
Date: Thu, 06 Sep 2018 21:00:54 +0000
Message-ID: <46207.patch.5dd13aa023c9@nixpkgs.nixlore.dev>
In-Reply-To: <46207@nixpkgs.nixlore.dev>
References: <46207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46207/commits/5dd13aa023c9b063c6fc9ceb6b50f8ffcb0fd7c1
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 default.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/default.nix b/default.nix
index f4b2640ac5a0..e86193d289fb 100644
--- a/default.nix
+++ b/default.nix
@@ -1,15 +1,26 @@
 let requiredVersion = import ./lib/minver.nix; in
 
 if ! builtins ? nixVersion || builtins.compareVersions requiredVersion builtins.nixVersion == 1 then
+   let
+    fallback-paths = import ./nixos/modules/installer/tools/nix-fallback-paths.nix;
 
-  abort ''
+   in abort ''
 
     This version of Nixpkgs requires Nix >= ${requiredVersion}, please upgrade:
 
     - If you are running NixOS, `nixos-rebuild' can be used to upgrade your system.
 
-    - Alternatively, with Nix > 2.0 `nix upgrade-nix' can be used to imperatively
-      upgrade Nix. You may use `nix-env --version' to check which version you have.
+    - If you have a multi-user Nix installation on macOS, update Nix by running:
+
+          sudo -i nix-store -r ${fallback-paths.x86_64-darwin};
+          sudo -i ${fallback-paths.x86_64-darwin}/bin/nix-env --uninstall nix
+          sudo -i ${fallback-paths.x86_64-darwin}/bin/nix-env -i ${fallback-paths.x86_64-darwin}
+          sudo launchctl unload /Library/LaunchDaemons/org.nixos.nix-daemon.plist
+          sudo launchctl load /Library/LaunchDaemons/org.nixos.nix-daemon.plist
+
+        if you have done that and still see this error message, also run:
+
+          ${fallback-paths.x86_64-darwin}/bin/nix-env -i ${fallback-paths.x86_64-darwin}
 
     - If you installed Nix using the install script (https://nixos.org/nix/install),
       it is safe to upgrade by running it again:
