From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] removed quotes when not needed as suggested by @aszlig
Date: Sun, 26 Aug 2018 01:14:44 +0000
Message-ID: <45638.patch.7bc2a0dd64eb@nixpkgs.nixlore.dev>
In-Reply-To: <45638@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638/commits/7bc2a0dd64eb3512488c8dd981186a5b0b5c3e92
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/incron.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/monitoring/incron.nix b/nixos/modules/services/monitoring/incron.nix
index b366597fb2b2..3857186f42dd 100644
--- a/nixos/modules/services/monitoring/incron.nix
+++ b/nixos/modules/services/monitoring/incron.nix
@@ -79,13 +79,13 @@ in
     # incron won't read symlinks
     environment.etc."incron.d/system" = {
       mode = "0444";
-      text = "${cfg.systab}";
+      text = ${cfg.systab};
     };
     environment.etc."incron.allow" = mkIf (cfg.allow != null) {
-      text = "${concatStringsSep "\n" cfg.allow}";
+      text = ${concatStringsSep "\n" cfg.allow};
     };
     environment.etc."incron.deny" = mkIf (cfg.deny != null) {
-      text = "${concatStringsSep "\n" cfg.deny}";
+      text = ${concatStringsSep "\n" cfg.deny};
     };
 
     systemd.services.incron = {
