From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] nixos/mailman: restart services when config changed
Date: Fri, 10 Jan 2020 15:01:59 +0000
Message-ID: <77444.patch.f8f151fe0138@nixpkgs.nixlore.dev>
In-Reply-To: <77444@nixpkgs.nixlore.dev>
References: <77444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77444/commits/f8f151fe0138ef2049b4b95d69a1d5fe4539d1f6
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/mailman.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
index 6142fd11b0b3..547db8216ad1 100644
--- a/nixos/modules/services/mail/mailman.nix
+++ b/nixos/modules/services/mail/mailman.nix
@@ -209,6 +209,7 @@ in {
     systemd.services.mailman = {
       description = "GNU Mailman Master Process";
       after = [ "network.target" ];
+      restartTriggers = [ config.environment.etc."mailman.cfg".source ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
         ExecStart = "${pkgs.mailman}/bin/mailman start";
@@ -280,6 +281,7 @@ in {
     systemd.services.mailman-daily = {
       description = "Trigger daily Mailman events";
       startAt = "daily";
+      restartTriggers = [ config.environment.etc."mailman.cfg".source ];
       serviceConfig = {
         ExecStart = "${pkgs.mailman}/bin/mailman digests --send";
         User = "mailman";
