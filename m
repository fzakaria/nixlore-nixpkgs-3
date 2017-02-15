From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages: use a more direct mirror
Date: Wed, 15 Feb 2017 14:37:32 +0000
Message-ID: <22833.patch.2041bf9b141f@nixpkgs.nixlore.dev>
In-Reply-To: <22833@nixpkgs.nixlore.dev>
References: <22833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22833/commits/2041bf9b141fa431a31dd801657d491d224bddbf
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pypi.io domain is redirected two (!) times and lands on the URL added by
this commit.
---
 pkgs/build-support/fetchurl/mirrors.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index e3759fe49cd8..7071fa18c231 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -387,6 +387,9 @@ rec {
 
   # Python PyPI mirrors
   pypi = [
+    https://files.pythonhosted.org/packages/source/
+    # pypi.io is a more semantic link, but atm it’s referencing
+    # files.pythonhosted.org over two redirects
     https://pypi.io/packages/source/
   ];
 
