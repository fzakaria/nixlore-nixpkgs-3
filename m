From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pandoc-drawio-filter: fix Python metadata version mismatch
Date: Sat, 26 Dec 2026 12:19:18 +0000
Message-ID: <607618.patch.cd01ea9733bb@nixpkgs.nixlore.dev>
In-Reply-To: <607618@nixpkgs.nixlore.dev>
References: <607618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607618/commits/cd01ea9733bb74baa6c265819b67670d108a2b9a
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pandoc-drawio-filter/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pa/pandoc-drawio-filter/package.nix b/pkgs/by-name/pa/pandoc-drawio-filter/package.nix
index dad4b5e784be..020ae8b6a3d4 100644
--- a/pkgs/by-name/pa/pandoc-drawio-filter/package.nix
+++ b/pkgs/by-name/pa/pandoc-drawio-filter/package.nix
@@ -24,6 +24,12 @@ let
 
     inherit src version;
 
+    # The 1.1 tag still declares 1.0 in setup.py.
+    postPatch = ''
+      substituteInPlace setup.py \
+        --replace-fail 'version="1.0"' 'version="${version}"'
+    '';
+
     propagatedBuildInputs = [
       drawio-headless
       python3Packages.pandocfilters
