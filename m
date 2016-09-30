From: "Thomas Strobel" <4ZKTUB6TEP74PYJOPWIR013S2AV29YUBW5F9ZH2F4D5UMJUJ6S@hash.domains>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] module supplicant.nix: fix: restarting of supplicant after resume
Date: Fri, 30 Sep 2016 00:35:42 +0000
Message-ID: <19093.patch.2d6c1d02a8f8@nixpkgs.nixlore.dev>
In-Reply-To: <19093@nixpkgs.nixlore.dev>
References: <19093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19093/commits/2d6c1d02a8f83af7f1eee9c97fd5681677b2b26f
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/supplicant.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/supplicant.nix b/nixos/modules/services/networking/supplicant.nix
index 16c4ee7e33bb..d9ad25773798 100644
--- a/nixos/modules/services/networking/supplicant.nix
+++ b/nixos/modules/services/networking/supplicant.nix
@@ -39,7 +39,8 @@ let
         after = deps;
         before = [ "network.target" ];
         # Receive restart event after resume
-        partOf = [ "post-resume.target" ];
+	# TODO: resuming via systemd target seems broken; use explicit restart via powerManagement.resumeCommands
+        # partOf = [ "post-resume.target" ];
 
         path = [ pkgs.coreutils ];
 
@@ -225,6 +226,11 @@ in
 
     systemd.services = mapAttrs' (n: v: nameValuePair (serviceName n) (supplicantService n v)) cfg;
 
+    powerManagement.resumeCommands =
+      "\n# Resume supplicants\n"
+      + (concatMapStringsSep "\n" (s: "${config.systemd.package}/bin/systemctl restart ${serviceName s}.service") (attrNames cfg))
+      + "\n";
+
     services.udev.packages = [
       (pkgs.writeTextFile {
         name = "99-zzz-60-supplicant.rules";
