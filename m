From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] remove workaround for uwsgi < 2.0.19
Date: Sat, 11 Apr 2020 19:46:54 +0000
Message-ID: <85023.patch.2b0cfa48abe3@nixpkgs.nixlore.dev>
In-Reply-To: <85023@nixpkgs.nixlore.dev>
References: <85023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85023/commits/2b0cfa48abe311e85785b94d8efa23d104e0e9b8
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/ihatemoney/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/ihatemoney/default.nix b/nixos/modules/services/web-apps/ihatemoney/default.nix
index b7c646df238f..68769ac8c031 100644
--- a/nixos/modules/services/web-apps/ihatemoney/default.nix
+++ b/nixos/modules/services/web-apps/ihatemoney/default.nix
@@ -132,9 +132,6 @@ in
             chdir = "${pkg}/${pkg.pythonModule.sitePackages}/ihatemoney";
             env = [ "IHATEMONEY_SETTINGS_FILE_PATH=${configFile}" ];
             pythonPackages = self: [ self.ihatemoney ];
-            # workaround for https://github.com/unbit/uwsgi/issues/1126
-            # probably fixed in uwsgi 2.0.19 https://github.com/unbit/uwsgi/commit/d0444450a195f218456a2149d9c2066afa0ae52a
-            wsgi-disable-file-wrapper = true;
           } // cfg.uwsgiConfig;
         };
       };
