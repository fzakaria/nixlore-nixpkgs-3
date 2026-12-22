From: "bodharma" <bohdan@lesiv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pam: start lastlog2-import with multi-user.target
Date: Tue, 22 Dec 2026 20:20:13 +0000
Message-ID: <606113.patch.e89f6b544555@nixpkgs.nixlore.dev>
In-Reply-To: <606113@nixpkgs.nixlore.dev>
References: <606113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606113/commits/e89f6b54455573a2290b2a6d16a9b7212c660669
X-GitHub-Login: bodharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index db800be0dcce..feaffe63728e 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -2709,7 +2709,7 @@ in
           tmpfiles.packages = [ pkgs.util-linux.lastlog ]; # /lib/tmpfiles.d/lastlog2-tmpfiles.conf
           services.lastlog2-import = {
             enable = true;
-            wantedBy = [ "default.target" ];
+            wantedBy = [ "multi-user.target" ];
             after = [
               "local-fs.target"
               "systemd-tmpfiles-setup.service"
