From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] nixos/ihatemoney: work around bug in uwsgi
Date: Sat, 11 Apr 2020 19:46:44 +0000
Message-ID: <85023.patch.3603c4e16353@nixpkgs.nixlore.dev>
In-Reply-To: <85023@nixpkgs.nixlore.dev>
References: <85023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85023/commits/3603c4e16353d10771a0c973f71a95345ee33156
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

happens when dowbloading csv reports
---
 nixos/modules/services/web-apps/ihatemoney/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/web-apps/ihatemoney/default.nix b/nixos/modules/services/web-apps/ihatemoney/default.nix
index 68769ac8c031..b7c646df238f 100644
--- a/nixos/modules/services/web-apps/ihatemoney/default.nix
+++ b/nixos/modules/services/web-apps/ihatemoney/default.nix
@@ -132,6 +132,9 @@ in
             chdir = "${pkg}/${pkg.pythonModule.sitePackages}/ihatemoney";
             env = [ "IHATEMONEY_SETTINGS_FILE_PATH=${configFile}" ];
             pythonPackages = self: [ self.ihatemoney ];
+            # workaround for https://github.com/unbit/uwsgi/issues/1126
+            # probably fixed in uwsgi 2.0.19 https://github.com/unbit/uwsgi/commit/d0444450a195f218456a2149d9c2066afa0ae52a
+            wsgi-disable-file-wrapper = true;
           } // cfg.uwsgiConfig;
         };
       };
