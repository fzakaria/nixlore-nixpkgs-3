From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/doc: document running sysinit services on every switch
Date: Thu, 31 Dec 2026 01:29:34 +0000
Message-ID: <609670.patch.5ca94ace0c2a@nixpkgs.nixlore.dev>
In-Reply-To: <609670@nixpkgs.nixlore.dev>
References: <609670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609670/commits/5ca94ace0c2af0b36d07adab47b8b6529e79e91f
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The manual only shows how to restart a sysinit service when its
configuration changes. Services that repair state changed by something
else, such as systemd-tmpfiles-resetup.service, need to run on every
switch instead.
---
 .../manual/development/unit-handling.section.md | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/development/unit-handling.section.md b/nixos/doc/manual/development/unit-handling.section.md
index 709a55f934d6..2d4bf5104998 100644
--- a/nixos/doc/manual/development/unit-handling.section.md
+++ b/nixos/doc/manual/development/unit-handling.section.md
@@ -95,8 +95,7 @@ restarted correctly. This applies both to the ordering between these sysinit
 services as well as ensuring that sysinit units are restarted before "normal"
 units.
 
-To make an existing sysinit service restart correctly during system switch, you
-have to declare:
+To restart an existing sysinit service in the correct order when its configuration changes, declare:
 
 ```nix
 {
@@ -108,4 +107,16 @@ have to declare:
 }
 ```
 
-You need to configure appropriate `restartTriggers` specific to your service.
+Set `restartTriggers` to the configuration files that your service reads.
+
+To run your service on every switch, even if nothing changed, replace `restartTriggers` with `partOf`:
+
+```nix
+{
+  systemd.services.my-sysinit = {
+    requiredBy = [ "sysinit-reactivation.target" ];
+    before = [ "sysinit-reactivation.target" ];
+    partOf = [ "sysinit-reactivation.target" ];
+  };
+}
+```
