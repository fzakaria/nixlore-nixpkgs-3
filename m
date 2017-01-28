From: "Pradeep Chhetri" <pradeep.chhetri89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] certbot: 0.9.3 -> 0.10.2
Date: Sat, 28 Jan 2017 20:40:54 +0000
Message-ID: <22239.patch.6626df0f9c97@nixpkgs.nixlore.dev>
In-Reply-To: <22239@nixpkgs.nixlore.dev>
References: <22239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22239/commits/6626df0f9c97e796c31742d914630c3e1cdf84a4
X-GitHub-Login: pradeepchhetri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/certbot/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/certbot/default.nix b/pkgs/tools/admin/certbot/default.nix
index 8ff147faacc4..c0bce5fc57bf 100644
--- a/pkgs/tools/admin/certbot/default.nix
+++ b/pkgs/tools/admin/certbot/default.nix
@@ -4,13 +4,13 @@
 
 python2Packages.buildPythonApplication rec {
   name = "certbot-${version}";
-  version = "0.9.3";
+  version = "0.10.2";
 
   src = fetchFromGitHub {
     owner = "certbot";
     repo = "certbot";
     rev = "v${version}";
-    sha256 = "03yfr8vlq62l0h14qk03flrkbvbv9mc5cf6rmh37naj8jwpl8cic";
+    sha256 = "0j3i6381nb7x6vysi12swvry31bpzj8lg7ikkb5c50bciwbyvwxp";
   };
 
   propagatedBuildInputs = with python2Packages; [
@@ -46,7 +46,7 @@ python2Packages.buildPythonApplication rec {
     homepage = src.meta.homepage;
     description = "ACME client that can obtain certs and extensibly update server configurations";
     platforms = platforms.unix;
-    maintainers = [ maintainers.domenkozar ];
+    maintainers = with maintainers; [ domenkozar pradeepchhetri ];
     license = licenses.asl20;
   };
 }
