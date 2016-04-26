From: "Christian Zagrodnick" <cz@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] Use channel URL provided by directory
Date: Tue, 26 Apr 2016 09:01:34 +0000
Message-ID: <14995.patch.dc3e92d17a09@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/dc3e92d17a095765d0484a04f6e1e012bff3ac16
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re #19880
---
 nixos/modules/flyingcircus/manage/src/fc-manage.py | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/flyingcircus/manage/src/fc-manage.py b/nixos/modules/flyingcircus/manage/src/fc-manage.py
index 4d87a70291f8..b0443a3850e8 100755
--- a/nixos/modules/flyingcircus/manage/src/fc-manage.py
+++ b/nixos/modules/flyingcircus/manage/src/fc-manage.py
@@ -112,9 +112,8 @@ def build_channel(build_options):
     print('Switching channel ...')
     try:
         os.system(
-            'nix-channel --add '
-            'https://hydra.flyingcircus.io/channels/branches/{} nixos'.format(
-                enc['parameters']['environment']))
+            'nix-channel --add {} nixos'.format(
+                enc['parameters']['environment_url']))
         os.system('nix-channel --update')
         os.system('nixos-rebuild --no-build-output switch {}'.format(
                   ' '.join(build_options)))
