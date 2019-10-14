From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.ansible: add support for hcloud
Date: Mon, 14 Oct 2019 11:00:13 +0000
Message-ID: <71112.patch.f48693e59316@nixpkgs.nixlore.dev>
In-Reply-To: <71112@nixpkgs.nixlore.dev>
References: <71112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71112/commits/f48693e59316848af3b697868f174cc8dc4b6563
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ansible/default.nix b/pkgs/development/python-modules/ansible/default.nix
index fab3c0df58c5..f03e8a5bf3e2 100644
--- a/pkgs/development/python-modules/ansible/default.nix
+++ b/pkgs/development/python-modules/ansible/default.nix
@@ -14,6 +14,7 @@
 , dopy
 , windowsSupport ? false
 , pywinrm
+, hcloud # hcloud plugin
 }:
 
 buildPythonPackage rec {
@@ -39,7 +40,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     pycrypto paramiko jinja2 pyyaml httplib2 boto
-    six netaddr dnspython jmespath dopy
+    six netaddr dnspython jmespath dopy hcloud
   ] ++ lib.optional windowsSupport pywinrm;
 
   # dificult to test
