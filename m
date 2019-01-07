From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] searx: fix build error
Date: Mon, 07 Jan 2019 10:58:27 +0000
Message-ID: <53557.patch.dbbc890ba5b5@nixpkgs.nixlore.dev>
In-Reply-To: <53557@nixpkgs.nixlore.dev>
References: <53557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53557/commits/dbbc890ba5b52786d17910622e0e06ff9f8e8d0b
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/searx/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/web-apps/searx/default.nix b/pkgs/servers/web-apps/searx/default.nix
index 59d3a387b606..04f67daeb8e3 100644
--- a/pkgs/servers/web-apps/searx/default.nix
+++ b/pkgs/servers/web-apps/searx/default.nix
@@ -29,6 +29,12 @@ buildPythonApplication rec {
       --replace 'pep8==1.7.1' 'pep8==1.7.*' \
       --replace 'splinter==0.7.5' 'splinter' \
       --replace 'selenium==3.5.0' 'selenium'
+
+    # fix decoding when loading the README
+    substituteInPlace setup.py --replace \
+      'open(os.path.join(os.path.dirname(__file__), *rnames)).read()' \
+      'open(os.path.join(os.path.dirname(__file__), *rnames),
+            encoding="utf-8").read()'
   '';
 
   propagatedBuildInputs = [
