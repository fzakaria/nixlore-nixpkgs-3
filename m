From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] sabnzbd: build translations
Date: Fri, 27 Nov 2026 19:39:20 +0000
Message-ID: <594319.patch.35ed90db6eef@nixpkgs.nixlore.dev>
In-Reply-To: <594319@nixpkgs.nixlore.dev>
References: <594319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594319/commits/35ed90db6eef81846fc9d2e34197f8bf3e9d4887
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sabnzbd/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sa/sabnzbd/package.nix b/pkgs/by-name/sa/sabnzbd/package.nix
index 7e7706e92729..56560bde307e 100644
--- a/pkgs/by-name/sa/sabnzbd/package.nix
+++ b/pkgs/by-name/sa/sabnzbd/package.nix
@@ -122,6 +122,10 @@ python3Packages.buildPythonApplication rec {
     "test_nntp"
   ];
 
+  preBuild = ''
+    ${python3Packages.python.interpreter} tools/make_mo.py
+  '';
+
   installPhase = ''
     runHook preInstall
 
