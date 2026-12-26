From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pdfding,pretalx: relax qrcode dep
Date: Sat, 26 Dec 2026 15:27:44 +0000
Message-ID: <607676.patch.2f17c76591a2@nixpkgs.nixlore.dev>
In-Reply-To: <607676@nixpkgs.nixlore.dev>
References: <607676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607676/commits/2f17c76591a263b74a3af652938aed655d99c7a5
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226152744.uJYZHoYu9nB4dNyNP7Zfeg1dmOaaXkIexkcgoFG_Fhk@z>

---
 pkgs/by-name/pd/pdfding/package.nix | 1 +
 pkgs/by-name/pr/pretalx/package.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/by-name/pd/pdfding/package.nix b/pkgs/by-name/pd/pdfding/package.nix
index bb0b13fd0582..60b27d2255cc 100644
--- a/pkgs/by-name/pd/pdfding/package.nix
+++ b/pkgs/by-name/pd/pdfding/package.nix
@@ -143,6 +143,7 @@ python.pkgs.buildPythonPackage (finalAttrs: {
     "psycopg2-binary"
     "pypdf"
     "pypdfium2"
+    "qrcode"
   ];
 
   checkInputs = with python.pkgs; [
diff --git a/pkgs/by-name/pr/pretalx/package.nix b/pkgs/by-name/pr/pretalx/package.nix
index 672e5194e63f..0d471535bc72 100644
--- a/pkgs/by-name/pr/pretalx/package.nix
+++ b/pkgs/by-name/pr/pretalx/package.nix
@@ -89,6 +89,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     "pillow"
     "publicsuffixlist"
     "python-dateutil"
+    "qrcode"
     "redis"
     "reportlab"
     "requests"
