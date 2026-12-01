From: "abanksss" <25509383+abanksss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/tests/freshrss: add Apache and OIDC tests
Date: Tue, 01 Dec 2026 06:25:59 +0000
Message-ID: <595963.patch.e49494c0d06e@nixpkgs.nixlore.dev>
In-Reply-To: <595963@nixpkgs.nixlore.dev>
References: <595963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595963/commits/e49494c0d06ed9fb690a7e14e5df0e5aeb5db09e
X-GitHub-Login: abanksss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/freshrss/default.nix |   2 +
 nixos/tests/freshrss/httpd.nix   |  21 ++++++
 nixos/tests/freshrss/oidc.nix    | 124 +++++++++++++++++++++++++++++++
 3 files changed, 147 insertions(+)
 create mode 100644 nixos/tests/freshrss/httpd.nix
 create mode 100644 nixos/tests/freshrss/oidc.nix

diff --git a/nixos/tests/freshrss/default.nix b/nixos/tests/freshrss/default.nix
index 707fb63b4a6f..a0b48e27dffa 100644
--- a/nixos/tests/freshrss/default.nix
+++ b/nixos/tests/freshrss/default.nix
@@ -3,7 +3,9 @@
 {
   extensions = runTest ./extensions.nix;
   http-auth = runTest ./http-auth.nix;
+  httpd = runTest ./httpd.nix;
   none-auth = runTest ./none-auth.nix;
+  oidc = runTest ./oidc.nix;
   pgsql = runTest ./pgsql.nix;
   nginx-sqlite = runTest ./nginx-sqlite.nix;
   caddy-sqlite = runTest ./caddy-sqlite.nix;
diff --git a/nixos/tests/freshrss/httpd.nix b/nixos/tests/freshrss/httpd.nix
new file mode 100644
index 000000000000..4a4e686276c8
--- /dev/null
+++ b/nixos/tests/freshrss/httpd.nix
@@ -0,0 +1,21 @@
+{ lib, ... }:
+{
+  name = "freshrss-httpd";
+  meta.maintainers = with lib.maintainers; [ abanksss ];
+
+  nodes.machine = {
+    services.freshrss = {
+      enable = true;
+      baseUrl = "http://localhost";
+      webserver = "httpd";
+      authType = "none";
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("httpd.service")
+    machine.wait_for_open_port(80)
+    response = machine.succeed("curl --fail-with-body --silent http://localhost/i/")
+    assert "<title>FreshRSS</title>" in response, "FreshRSS page didn't load through Apache httpd"
+  '';
+}
diff --git a/nixos/tests/freshrss/oidc.nix b/nixos/tests/freshrss/oidc.nix
new file mode 100644
index 000000000000..6d773926e936
--- /dev/null
+++ b/nixos/tests/freshrss/oidc.nix
@@ -0,0 +1,124 @@
+{ lib, ... }:
+let
+  oidcPort = 5556;
+  oidcIssuer = "http://127.0.0.1:${toString oidcPort}/dex";
+  siteUrl = "http://localhost";
+  user = {
+    username = "user";
+    email = "user@example.com";
+    password = "password";
+  };
+in
+{
+  name = "freshrss-oidc";
+  meta.maintainers = with lib.maintainers; [ abanksss ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.freshrss = {
+        enable = true;
+        baseUrl = siteUrl;
+        authType = "oidc";
+        defaultUser = user.username;
+        oidc = {
+          issuer = oidcIssuer;
+          clientId = "freshrss";
+          clientSecretFile = "/etc/dex/freshrss-secret";
+          cryptoPassphraseFile = pkgs.writeText "freshrss-oidc-crypto" "0123456789abcdef0123456789abcdef";
+        };
+      };
+
+      services.dex = {
+        enable = true;
+        settings = {
+          issuer = oidcIssuer;
+          storage.type = "memory";
+          web.http = "127.0.0.1:${toString oidcPort}";
+          oauth2.skipApprovalScreen = true;
+          staticClients = [
+            {
+              id = "freshrss";
+              name = "FreshRSS";
+              redirectURIs = [ "${siteUrl}/i/oidc/" ];
+              secretFile = "/etc/dex/freshrss-secret";
+            }
+          ];
+          enablePasswordDB = true;
+          staticPasswords = [
+            {
+              inherit (user) email username;
+              preferredUsername = user.username;
+              # bcrypt hash of the test password "password".
+              hash = "$2a$10$2b2cU8CPhOTaGrs1HRQuAueS7JTT5ZHsHSzYiFPm1leZck7Mc8T4W";
+              userID = "08a8684b-db88-4b73-90a9-3cd1661f5466";
+            }
+          ];
+        };
+      };
+
+      environment.etc."dex/freshrss-secret" = {
+        mode = "0444";
+        text = "freshrss-secret";
+      };
+
+      networking.firewall.allowedTCPPorts = [ 80 ];
+    };
+
+  testScript = ''
+    import re
+    from html import unescape
+    from shlex import quote
+    from urllib.parse import urljoin
+
+    SITE_URL = "${siteUrl}"
+    ISSUER = "${oidcIssuer}"
+    USERNAME = "${user.username}"
+    EMAIL = "${user.email}"
+    PASSWORD = "${user.password}"
+    COOKIE_JAR = "/tmp/cookies"
+
+    def curl(url, *flags):
+        cmd = ["curl", "--fail-with-body", "-sS", "-b", COOKIE_JAR, "-c", COOKIE_JAR, *flags, url]
+        return machine.succeed(" ".join(quote(arg) for arg in cmd))
+
+    def redirect_target(url, *flags):
+        target = curl(url, "-o", "/dev/null", "-w", "%{redirect_url}", *flags)
+        assert target, f"expected {url} to redirect"
+        return target
+
+    start_all()
+
+    with subtest("FreshRSS, Apache httpd, and Dex are running"):
+        machine.wait_for_unit("httpd.service")
+        machine.wait_for_open_port(80)
+        machine.wait_for_unit("dex.service")
+        machine.wait_for_open_port(${toString oidcPort})
+        machine.wait_until_succeeds(
+            f"curl -fsS -o /dev/null {ISSUER}/.well-known/openid-configuration"
+        )
+
+    with subtest("An unauthenticated visitor is redirected to Dex"):
+        dex_auth_url = redirect_target(f"{SITE_URL}/i/")
+        assert dex_auth_url.startswith(ISSUER), f"unexpected OIDC redirect: {dex_auth_url}"
+
+    with subtest("Dex serves the login form"):
+        login_form, login_page_url = curl(dex_auth_url, "-L", "-w", "\n%{url_effective}").rsplit("\n", 1)
+        match = re.search(r'<form\b[^>]*\baction="([^"]+)"', login_form)
+        assert match, "no action found in Dex login form"
+        login_url = urljoin(login_page_url, unescape(match.group(1)))
+
+    with subtest("Valid credentials authenticate through OIDC"):
+        page = curl(
+            login_url,
+            "-L",
+            "--data-urlencode", f"login={EMAIL}",
+            "--data-urlencode", f"password={PASSWORD}",
+        )
+        assert f"Account: {USERNAME}" in page, "OIDC login did not authenticate the FreshRSS user"
+
+    with subtest("The authenticated session remains usable"):
+        page = curl(f"{SITE_URL}/i/")
+        assert f"Account: {USERNAME}" in page, "FreshRSS did not retain the authenticated session"
+  '';
+}
