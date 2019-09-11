From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/mailman: httpd.services requires mailman-web in the systemd sense
Date: Wed, 11 Sep 2019 13:43:03 +0000
Message-ID: <68500.patch.4d7224d3d7cb@nixpkgs.nixlore.dev>
In-Reply-To: <68500@nixpkgs.nixlore.dev>
References: <68500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68500/commits/4d7224d3d7cbb04c3e69457eb3223e535937adb6
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When mailman-web restarts, it removes the generated "static" directory. This
breaks a currently running httpd process, which needs a re-start, too, to
obtain a new handle for the newly generated path.

(cherry picked from commit 0cc37b3cfa64ffca70347566f0823010d48bbd97)
---
 nixos/modules/services/mail/mailman.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
index a3c007a55c94..5ed07d7deb32 100644
--- a/nixos/modules/services/mail/mailman.nix
+++ b/nixos/modules/services/mail/mailman.nix
@@ -184,7 +184,7 @@ in {
     systemd.services.mailman-web = {
       description = "Init Postorius DB";
       before = [ "httpd.service" ];
-      wantedBy = [ "httpd.service" ];
+      requiredBy = [ "httpd.service" ];
       script = ''
         ${djangoExe}/bin/mailman-django-admin migrate --pythonpath ${cfg.webRoot} --settings settings
         rm -rf static
