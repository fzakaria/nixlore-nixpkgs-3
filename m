From: "Christian Zagrodnick" <cz@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] dump service check configuration human readable
Date: Mon, 09 May 2016 09:04:12 +0000
Message-ID: <15315.patch.509545e38cdc@nixpkgs.nixlore.dev>
In-Reply-To: <15315@nixpkgs.nixlore.dev>
References: <15315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15315/commits/509545e38cdc72f1589bcf712ace259815777383
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/manage/src/fc-monitor.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/flyingcircus/manage/src/fc-monitor.py b/nixos/modules/flyingcircus/manage/src/fc-monitor.py
index 3a4879d6ebe8..d0f43d462e2c 100755
--- a/nixos/modules/flyingcircus/manage/src/fc-monitor.py
+++ b/nixos/modules/flyingcircus/manage/src/fc-monitor.py
@@ -64,7 +64,7 @@ def write_checks(directory=None, config_file=None, **kw):
         old_check_configuration = None
     if old_check_configuration != sensu_checks:
         with open(config_file, 'w') as f:
-            json.dump(sensu_checks, f)
+            json.dump(sensu_checks, f, indent=2, sort_keys=True)
 
 
 def handle_result(directory=None, enc=None, **kw):
