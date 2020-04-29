From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/google-oslogin: bump package, make tests more readable
Date: Wed, 29 Apr 2020 12:49:52 +0000
Message-ID: <86319.c621182511@nixpkgs.nixlore.dev>
In-Reply-To: <86319@nixpkgs.nixlore.dev>
References: <86319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86319#issuecomment-621182511
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For posterity: I also tried to include a test testing additional group memberships (which should also have become possible in the meantime), but couldn't get it to work yet.

If someone wants to pick this up in the future, below patch might help:
```
commit a51b74d7c3631a076b558d32a1c5a26608b2df1c
Author: Florian Klink <flokli@flokli.de>
Date:   Wed Apr 29 14:36:21 2020 +0200

    nixos/oslogin: add group support

diff --git a/nixos/tests/google-oslogin/default.nix b/nixos/tests/google-oslogin/default.nix
index 97783c81f39..8de932f3f70 100644
--- a/nixos/tests/google-oslogin/default.nix
+++ b/nixos/tests/google-oslogin/default.nix
@@ -69,6 +69,11 @@ in {
     client.succeed(
         f"ssh {MOCKADMIN}@server '/run/wrappers/bin/sudo /run/current-system/sw/bin/id' | grep -q 'root'"
     )
+
+    # mockadmin should be part of the foogrp group
+    client.succeed(
+        f"ssh {MOCKADMIN}@server '/run/wrappers/bin/sudo /run/current-system/sw/bin/id' | grep -q 'foogrp'"
+    )
   '';
   })
 
diff --git a/nixos/tests/google-oslogin/server.py b/nixos/tests/google-oslogin/server.py
index 5ea9bbd2c96..410b534f5b1 100644
--- a/nixos/tests/google-oslogin/server.py
+++ b/nixos/tests/google-oslogin/server.py
@@ -102,6 +102,16 @@ class ReqHandler(BaseHTTPRequestHandler):
 
             self._send_json_ok(gen_mockuser(username=username, uid=uid, gid=uid, home_directory=f"/home/{username}", snakeoil_pubkey=SNAKEOIL_PUBLIC_KEY))
             return
+        # groups endpoint
+        elif pu.path == "/computeMetadata/v1/oslogin/groups":
+            if params.get('email') == [gen_email(MOCKUSER)]:
+                groups = []
+            elif params.get('email') == [gen_email(MOCKADMIN)]:
+                groups = [dict(gid=8000, name="foogrp")]
+            else:
+                self._send_404()
+            data = dict(nextPageToken=0, posixGroups=groups)
+            self._send_json_ok(data)
 
         # authorize endpoint
         elif pu.path == "/computeMetadata/v1/oslogin/authorize":
```
