From: "Kevin Quick" <quick@sparq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Removed extraneous comment; updated note reg testing use of network.
Date: Wed, 22 Nov 2017 00:54:35 +0000
Message-ID: <31923.patch.2233ae6a9977@nixpkgs.nixlore.dev>
In-Reply-To: <31923@nixpkgs.nixlore.dev>
References: <31923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31923/commits/2233ae6a9977f01095ad6944ecc1e0b6319842c4
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/thespian/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/thespian/default.nix b/pkgs/development/python-modules/thespian/default.nix
index e35861206c53..7a6ff3cc53d1 100644
--- a/pkgs/development/python-modules/thespian/default.nix
+++ b/pkgs/development/python-modules/thespian/default.nix
@@ -9,13 +9,12 @@ buildPythonPackage rec {
     inherit pname version;
     extension = "zip";
     sha256 = "0vvwsh3waxd5ldrayr86kdcshv07bp361fl7p16g9i044vklwly4";
-    # fdbbea4edb6bad0ac0e53fc7bc6970e78e12eef4944aa4146bcdcb573201676c";
   };
 
   # Do not run the test suite: it takes a long type and uses
-  # significant system resources.  Thespian tests are performed via
-  # it's Travis CI configuration and do not need to be duplicated
-  # here.
+  # significant system resources, including requiring localhost
+  # network operations.  Thespian tests are performed via it's Travis
+  # CI configuration and do not need to be duplicated here.
   doCheck = false;
 
   meta = with lib; {
