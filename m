From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixosTests.nginx*: review fixes
Date: Sun, 24 Nov 2019 19:44:07 +0000
Message-ID: <74072.patch.abbce768dc2a@nixpkgs.nixlore.dev>
In-Reply-To: <74072@nixpkgs.nixlore.dev>
References: <74072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74072/commits/abbce768dc2aceb21d234a018115bbf96a924b31
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Florian Klink <flokli@flokli.de>
---
 nixos/tests/nginx.nix | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/nixos/tests/nginx.nix b/nixos/tests/nginx.nix
index 8402015f8cc3..24e85d77c884 100644
--- a/nixos/tests/nginx.nix
+++ b/nixos/tests/nginx.nix
@@ -72,35 +72,32 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     url = "http://localhost/index.html"
 
 
-    def checkEtag():
-        etag = webserver.succeed(
-            f'curl -v {url} 2>&1 | sed -n -e "s/^< [Ee][Tt][Aa][Gg]: *//p"'
-        )
-        httpCode = webserver.succeed(
+    def check_etag():
+        etag = webserver.succeed(f'curl -v {url} 2>&1 | sed -n -e "s/^< etag: *//ip"')
+        http_code = webserver.succeed(
             f"curl -w '%{http_code}' -X HEAD -H 'If-None-Match: {etag}' {url}"
         )
-        assert httpCode == "304"
+        assert http_code == "304"
 
         return etag
 
 
     webserver.wait_for_unit("nginx")
-    webserver.wait_for_open_port("80")
+    webserver.wait_for_open_port(80)
 
     with subtest("check ETag if serving Nix store paths"):
-        oldEtag = checkEtag
+        old_etag = check_etag()
         webserver.succeed(
             "${etagSystem}/bin/switch-to-configuration test >&2"
         )
-        webserver.sleep(1)  # race condition
-        newEtag = checkEtag
-        assert oldEtag != newEtag
+        new_etag = check_etag()
+        assert old_etag != new_etag
 
     with subtest("config is reloaded on nixos-rebuild switch"):
         webserver.succeed(
             "${justReloadSystem}/bin/switch-to-configuration test >&2"
         )
-        webserver.wait_for_open_port("8080")
+        webserver.wait_for_open_port(8080)
         webserver.fail("journalctl -u nginx | grep -q -i stopped")
         webserver.succeed("journalctl -u nginx | grep -q -i reloaded")
 
