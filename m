From: "Christian Zagrodnick" <cz@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] support ports in service checks
Date: Mon, 09 May 2016 09:04:11 +0000
Message-ID: <15315.patch.e23739f27cbe@nixpkgs.nixlore.dev>
In-Reply-To: <15315@nixpkgs.nixlore.dev>
References: <15315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15315/commits/e23739f27cbe44d3e837a7e824c2a2f3fd428126
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re #21020
---
 nixos/modules/flyingcircus/manage/src/fc-monitor.py | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/flyingcircus/manage/src/fc-monitor.py b/nixos/modules/flyingcircus/manage/src/fc-monitor.py
index 8103b8bec690..3a4879d6ebe8 100755
--- a/nixos/modules/flyingcircus/manage/src/fc-monitor.py
+++ b/nixos/modules/flyingcircus/manage/src/fc-monitor.py
@@ -34,7 +34,9 @@ def get_sensucheck_configuration(servicechecks):
 
         command = [
             'check_http',
-            '-H', shlex.quote(url.netloc)]
+            '-H', shlex.quote(url.hostname)]
+        if url.port:
+            command.extend(['-p', str(url.port)])
         if path:
             command.extend(['-u', shlex.quote(path)])
         if url.scheme == 'https':
