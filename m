From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-daemon: add support for 'idle' IO scheduling class
Date: Sat, 11 Feb 2017 16:26:01 +0000
Message-ID: <22672.patch.95d9874eb4dd@nixpkgs.nixlore.dev>
In-Reply-To: <22672@nixpkgs.nixlore.dev>
References: <22672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22672/commits/95d9874eb4dde9bb310753d19403c8947db540d2
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-daemon.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index 7101cadfeed2..30ed46b7d9ff 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -151,11 +151,13 @@ in
       };
 
       daemonIONiceLevel = mkOption {
-        type = types.int;
+        type = types.either types.int (types.enum ["idle"]);
         default = 0;
         description = ''
-          Nix daemon process I/O priority. This priority propagates to build processes.
+          Nix daemon process I/O priority. "idle" only gets time when noone
+          else needs the disk. a numeric value uses the best-effort class:
           0 is the default Unix process I/O priority, 7 is the lowest.
+          This priority propagates to build processes.
         '';
       };
 
@@ -371,7 +373,8 @@ in
 
         serviceConfig =
           { Nice = cfg.daemonNiceLevel;
-            IOSchedulingPriority = cfg.daemonIONiceLevel;
+            IOSchedulingClass = if (cfg.daemonIONiceLevel == "idle") then "idle" else "best-effort";
+            IOSchedulingPriority = mkIf (cfg.daemonIONiceLevel != "idle") cfg.daemonIONiceLevel;
             LimitNOFILE = 4096;
           };
 
