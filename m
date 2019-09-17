From: =?utf-8?q?S=C3=A9bastien_Maret?= <sebastien.maret@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.astropy: disable tests
Date: Tue, 17 Sep 2019 13:23:00 +0000
Message-ID: <68964.patch.366fba347940@nixpkgs.nixlore.dev>
In-Reply-To: <68964@nixpkgs.nixlore.dev>
References: <68964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68964/commits/366fba34794088aa5bd581c9d040a7610d54ad27
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/astropy/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
index f46ca274f2e1..a47096c02b89 100644
--- a/pkgs/development/python-modules/astropy/default.nix
+++ b/pkgs/development/python-modules/astropy/default.nix
@@ -30,6 +30,12 @@ buildPythonPackage rec {
     substituteInPlace setup.cfg --replace "auto_use = True" "auto_use = False"
   '';
 
+  # Tests fails in astropy-3.2.1 with numpy-1.17.2:
+  # https://github.com/astropy/astropy/issues/8935
+  # This issue has been fixed upstream, but the latest release does
+  # not include the fix yet. Disable the tests for now.
+  doCheck = false;
+
   # Tests must be run from the build directory.  astropy/samp tests
   # require a network connection, so we ignore them. For some reason
   # pytest --ignore does not work, so we delete the tests instead.
