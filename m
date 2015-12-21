From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos cups-browsed: better link to avahi-daemon
Date: Mon, 21 Dec 2015 17:24:06 +0000
Message-ID: <11869.patch.2b9b9dc611e1@nixpkgs.nixlore.dev>
In-Reply-To: <11869@nixpkgs.nixlore.dev>
References: <11869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11869/commits/2b9b9dc611e10fa6d800970223ed87cf66ee3819
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link cups browsed daemon to reload or exit with the avahi-daemon.
---
 nixos/modules/services/printing/cupsd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
index 69c76cf97cfd..0fe25b66da08 100644
--- a/nixos/modules/services/printing/cupsd.nix
+++ b/nixos/modules/services/printing/cupsd.nix
@@ -247,6 +247,8 @@ in
 
         wantedBy = [ "multi-user.target" ];
         wants = [ "cups.service" "avahi-daemon.service" ];
+        bindsTo = [ "cups.service" "avahi-daemon.service" ];
+        partOf = [ "cups.service" "avahi-daemon.service" ];
         after = [ "cups.service" "avahi-daemon.service" ];
 
         path = [ cups ];
