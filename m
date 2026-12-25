From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npm-lockfile-fix: fix Python metadata version mismatch
Date: Fri, 25 Dec 2026 14:56:23 +0000
Message-ID: <607248.patch.c626f2956891@nixpkgs.nixlore.dev>
In-Reply-To: <607248@nixpkgs.nixlore.dev>
References: <607248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607248/commits/c626f2956891655667ce3f999e169113dfca42f4
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npm-lockfile-fix/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/np/npm-lockfile-fix/package.nix b/pkgs/by-name/np/npm-lockfile-fix/package.nix
index 1a16aaeb3b1c..eecb5e6aa87b 100644
--- a/pkgs/by-name/np/npm-lockfile-fix/package.nix
+++ b/pkgs/by-name/np/npm-lockfile-fix/package.nix
@@ -19,6 +19,12 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-P93OowrVkkOfX5XKsRsg0c4dZLVn2ZOonJazPmHdD7g=";
   };
 
+  # The v0.1.1 tag still declares 0.1.0 in setup.py.
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'version="0.1.0"' 'version="${finalAttrs.version}"'
+  '';
+
   build-system = with python3.pkgs; [
     setuptools
   ];
