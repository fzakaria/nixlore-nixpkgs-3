From: "montag451" <montag451@laposte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Add a comment to explain the choice of fetchFromGitHub instead of fetchPypi
Date: Sun, 14 Apr 2019 11:07:56 +0000
Message-ID: <59463.patch.48a5d481bacc@nixpkgs.nixlore.dev>
In-Reply-To: <59463@nixpkgs.nixlore.dev>
References: <59463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59463/commits/48a5d481baccb2d49305ed863b45c57f92ac6cd0
X-GitHub-Login: montag451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/annexremote/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/annexremote/default.nix b/pkgs/development/python-modules/annexremote/default.nix
index 22fcf6c12ffa..f37fa10757ea 100644
--- a/pkgs/development/python-modules/annexremote/default.nix
+++ b/pkgs/development/python-modules/annexremote/default.nix
@@ -9,6 +9,8 @@ buildPythonPackage rec {
   pname = "annexremote";
   version = "1.3.1";
 
+  # use fetchFromGitHub instead of fetchPypi because the test suite of
+  # the package is not included into the PyPI tarball
   src = fetchFromGitHub {
     rev = "v${version}";
     owner = "Lykos153";
