From: "Pacman99" <pachum99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nixos/loolwsd: set server_name setting when proxy is enabled
Date: Thu, 09 Jan 2020 18:02:12 +0000
Message-ID: <77383.patch.1a35404fe6d3@nixpkgs.nixlore.dev>
In-Reply-To: <77383@nixpkgs.nixlore.dev>
References: <77383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77383/commits/1a35404fe6d3d9f09912326e77924db387f1e92e
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/loolwsd/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/loolwsd/default.nix b/nixos/modules/services/web-apps/loolwsd/default.nix
index a7ef10420233..3647812eb51b 100644
--- a/nixos/modules/services/web-apps/loolwsd/default.nix
+++ b/nixos/modules/services/web-apps/loolwsd/default.nix
@@ -9,7 +9,7 @@ let
   pkg = cfg.package;
   corePkg = pkg.passthru.libreoffice;
   subdir = corePkg.pname;
-  cmdLineOpts = {
+  cmdLineOpts = with attrsets; {
     sys_template_path = "${dataDir}/systemplate";
     child_root_path = "${dataDir}/child-roots";
     file_server_root_path = "${pkg}/share/loolwsd";
@@ -21,7 +21,8 @@ let
     # LO treats allowed_languages as a list of prefixes, by taking the first two letters we
     # should be able to avoid mismatches of package name with the corresponding locale name
     "allowed_languages" = concatMapStringsSep " " (builtins.substring 0 2) cfg.dictionaries;
-  } // cfg.settings;
+  } // (optionalAttrs cfg.proxy.enable { server_name = cfg.proxy.hostname; })
+  // cfg.settings;
   cmdLineVal = v: if v == true then "true" else if v == false then "false" else escapeShellArg v;
 
   sysTemplateSetup = ./loolwsd-systemplate-setup-nixos;
