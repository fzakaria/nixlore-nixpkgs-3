From: "Thilo Billerbeck" <thilo.billerbeck@officerent.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] added certificate generation
Date: Mon, 13 Jan 2020 19:54:56 +0000
Message-ID: <77639.patch.cf28467f37ca@nixpkgs.nixlore.dev>
In-Reply-To: <77639@nixpkgs.nixlore.dev>
References: <77639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77639/commits/cf28467f37cac987fd5c8a830f4c99e59244c555
X-GitHub-Login: thilobillerbeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitlab.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index 32566b393cda..ec2a3bf626b8 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -909,6 +909,16 @@ in {
             rm -Rf ${cfg.statePath}/repositories/**/*.git/hooks
 
             ${pkgs.git}/bin/git config --global core.autocrlf "input"
+
+            # Create a key for the docker registry (Not finished yet)
+            ${if cfg.registry.enable != false then ''
+              mkdir /var/gitlab/certs
+              openssl req -new -newkey rsa:4096 > /var/gitlab/certs/registry.csr
+              openssl rsa -in /var/gitlab/certs/privkey.pem -out /var/gitlab/certs/registry.key
+              openssl x509 -in /var/gitlab/certs/registry.csr -out /var/gitlab/certs/registry.crt -req -signkey /var/gitlab/certs/registry.key -days 10000
+              chown -R ${cfg.user} /var/gitlab/certs
+              '' else ""
+            }
           '';
         in [
           "+${pkgs.writeShellScript "gitlab-pre-start-full-privileges" preStartFullPrivileges}"
