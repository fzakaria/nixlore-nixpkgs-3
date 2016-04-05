From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/60] nixos/taskserver: Properly indent CA config lines
Date: Tue, 05 Apr 2016 17:20:10 +0000
Message-ID: <14476.patch.1f410934f296@nixpkgs.nixlore.dev>
In-Reply-To: <14476@nixpkgs.nixlore.dev>
References: <14476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14476/commits/1f410934f296c12091c99eb6278e9afab6bcfcf3
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in functionality, but it's easier to read when properly
indented.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/services/misc/taskserver.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/misc/taskserver.nix b/nixos/modules/services/misc/taskserver.nix
index 2dc24df4cad1..d3ab9c80e077 100644
--- a/nixos/modules/services/misc/taskserver.nix
+++ b/nixos/modules/services/misc/taskserver.nix
@@ -48,13 +48,13 @@ let
 
     # certificates
     ${if needToCreateCA then ''
-    ca.cert = ${cfg.dataDir}/keys/ca.cert
-    server.cert = ${cfg.dataDir}/keys/server.cert
-    server.key = ${cfg.dataDir}/keys/server.key
+      ca.cert = ${cfg.dataDir}/keys/ca.cert
+      server.cert = ${cfg.dataDir}/keys/server.cert
+      server.key = ${cfg.dataDir}/keys/server.key
     '' else ''
-    ca.cert = ${cfg.caCert}
-    server.cert = ${cfg.server.cert}
-    server.key = ${cfg.server.key}
+      ca.cert = ${cfg.caCert}
+      server.cert = ${cfg.server.cert}
+      server.key = ${cfg.server.key}
     ''}
   '';
 
