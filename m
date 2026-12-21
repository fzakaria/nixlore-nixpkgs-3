From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/automatic-timezoned: enable polkit
Date: Mon, 21 Dec 2026 11:46:38 +0000
Message-ID: <605466.patch.bd4a118e4db2@nixpkgs.nixlore.dev>
In-Reply-To: <605466@nixpkgs.nixlore.dev>
References: <605466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605466/commits/bd4a118e4db27aacc165a85468e3504abbc3fb7a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 nixos/modules/services/system/automatic-timezoned.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/system/automatic-timezoned.nix b/nixos/modules/services/system/automatic-timezoned.nix
index c1156a269d39..8c87fa2d1b71 100644
--- a/nixos/modules/services/system/automatic-timezoned.nix
+++ b/nixos/modules/services/system/automatic-timezoned.nix
@@ -61,6 +61,8 @@ in
     # zone, rather than having the service silently override it.
     time.timeZone = null;
 
+    security.polkit.enable = true;
+
     security.polkit.extraConfig = ''
       polkit.addRule(function(action, subject) {
         if (action.id == "org.freedesktop.timedate1.set-timezone"
