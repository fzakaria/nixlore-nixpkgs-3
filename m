From: "Christopher Poole" <mail@christopherpoole.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] Disabling Py3k for apptools.
Date: Thu, 09 Oct 2014 07:08:38 +0000
Message-ID: <4430.patch.50aa88358ed1@nixpkgs.nixlore.dev>
In-Reply-To: <4430@nixpkgs.nixlore.dev>
References: <4430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4430/commits/50aa88358ed1ac7b59359fc600d83863d195e874
X-GitHub-Login: christopherpoole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cda0e704a3c3..eae4dc614f04 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -409,6 +409,8 @@ let
   apptools = buildPythonPackage {
     name = "apptools";
     version = "4.2.1";
+    disabled = isPy3k;
+
     src = fetchurl {
       url = "https://github.com/enthought/apptools/archive/4.2.1.zip";
       sha256 = "07pvynf6dclaarcjala2mxgf42lzndps6vs1hnl2pcbg6fp7wggf";
