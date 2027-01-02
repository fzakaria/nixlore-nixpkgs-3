From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dolibarr: fix NixOS integration
Date: Sat, 02 Jan 2027 08:42:37 +0000
Message-ID: <610489.patch.3017720727b1@nixpkgs.nixlore.dev>
In-Reply-To: <610489@nixpkgs.nixlore.dev>
References: <610489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610489/commits/3017720727b1635eedbc0d443b71b24d7b691393
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 401032c8e05844e1f1e398464c3a6b8d6e5bb191)

Assisted-by: OpenCode (mistral-5-flash)
---
 nixos/modules/services/web-apps/dolibarr.nix |  3 ++-
 nixos/tests/dolibarr.nix                     | 18 +++++++++++++-----
 pkgs/by-name/do/dolibarr/package.nix         |  5 ++++-
 3 files changed, 19 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-apps/dolibarr.nix b/nixos/modules/services/web-apps/dolibarr.nix
index 2ed5bbccd6e2..54fc50d44f20 100644
--- a/nixos/modules/services/web-apps/dolibarr.nix
+++ b/nixos/modules/services/web-apps/dolibarr.nix
@@ -446,7 +446,8 @@ in
         {
           root = lib.mkForce "${package}/htdocs";
           locations."/".index = "index.php";
-          locations."~ [^/]\\.php(/|$)" = {
+          # Anchor the match at the leading slash to satisfy gixy without changing routing.
+          locations."~ ^/.*[^/]\\.php(/|$)" = {
             extraConfig = ''
               fastcgi_split_path_info ^(.+?\.php)(/.*)$;
               fastcgi_pass unix:${config.services.phpfpm.pools.dolibarr.socket};
diff --git a/nixos/tests/dolibarr.nix b/nixos/tests/dolibarr.nix
index 1680a88e4029..65adaa38728d 100644
--- a/nixos/tests/dolibarr.nix
+++ b/nixos/tests/dolibarr.nix
@@ -40,13 +40,13 @@
       from html.parser import HTMLParser
       start_all()
 
-      csrf_token = None
       class TokenParser(HTMLParser):
+        csrf_token = None
         def handle_starttag(self, tag, attrs):
           attrs = dict(attrs) # attrs is an assoc list originally
           if tag == 'input' and attrs.get('name') == 'token':
-              csrf_token = attrs.get('value')
-              print(f'[+] Caught CSRF token: {csrf_token}')
+              self.csrf_token = attrs.get('value')
+              print(f'[+] Caught CSRF token: {self.csrf_token}')
         def handle_endtag(self, tag): pass
         def handle_data(self, data): pass
 
@@ -76,8 +76,16 @@
         # We do not want any redirect now as we have installed the machine.
         machine.succeed('curl -f -X GET http://localhost')
         # Test authentication to the webservice.
+        cookie_jar = '/tmp/dolibarr-cookies.txt'
         parser = TokenParser()
-        parser.feed(machine.succeed('curl -f -X GET http://localhost/index.php?mainmenu=login&username=root'))
-        machine.succeed(f'curl -f -X POST http://localhost/index.php?mainmenu=login&token={csrf_token}&username=root&password=hunter2')
+        login_page = machine.succeed(f'curl -f -c {cookie_jar} -X GET http://localhost/index.php?mainmenu=login&username=root')
+        parser.feed(login_page)
+        assert parser.csrf_token is not None
+        login_response = machine.succeed(
+          f'curl -fL -b {cookie_jar} -c {cookie_jar} '
+          f'--data "token={parser.csrf_token}&actionlogin=login&loginfunction=loginfunction&username=root&password=hunter2" '
+          'http://localhost/index.php?mainmenu=login'
+        )
+        assert '/user/logout.php' in login_response
     '';
 }
diff --git a/pkgs/by-name/do/dolibarr/package.nix b/pkgs/by-name/do/dolibarr/package.nix
index 6e3e5a3a245b..61413ff96ce0 100644
--- a/pkgs/by-name/do/dolibarr/package.nix
+++ b/pkgs/by-name/do/dolibarr/package.nix
@@ -10,6 +10,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "dolibarr";
   version = "24.0.5";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "Dolibarr";
     repo = "dolibarr";
@@ -42,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Enterprise resource planning (ERP) and customer relationship manager (CRM) server";
-    changelog = "https://github.com/Dolibarr/dolibarr/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/Dolibarr/dolibarr/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://dolibarr.org/";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ GaetanLepage ];
