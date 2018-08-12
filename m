From: =?utf-8?q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] coreutils: openssl only for linux.
Date: Sun, 12 Aug 2018 17:00:03 +0000
Message-ID: <44937.patch.624bbbb3378c@nixpkgs.nixlore.dev>
In-Reply-To: <44937@nixpkgs.nixlore.dev>
References: <44937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44937/commits/624bbbb3378cb1eb2e05b8bda213b398f4fb8fb3
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Darwin there is a complain:

output '/nix/store/2806zdbv3zdxpy8aslijdml84vrpqf39-stdenv-darwin' is not allowed to refer to the following paths:
/nix/store/4q1c84f1ynfvsd85a932375sg0jc89v8-bootstrap-tools
/nix/store/6r6xsb18p7cp32b2yhf5v46n0d50ng2s-openssl-1.0.2o
---
 pkgs/tools/misc/coreutils/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
index 6663a9ce210d..eb10a210a8fb 100644
--- a/pkgs/tools/misc/coreutils/default.nix
+++ b/pkgs/tools/misc/coreutils/default.nix
@@ -49,8 +49,9 @@ stdenv.mkDerivation rec {
     ];
 
 
-  buildInputs = [ gmp openssl ]
+  buildInputs = [ gmp ]
     ++ optional aclSupport acl
+    ++ optional stdenv.isLinux openssl
     ++ optional attrSupport attr
     ++ optionals hostPlatform.isCygwin [ autoreconfHook texinfo ]   # due to patch
     ++ optionals selinuxSupport [ libselinux libsepol ]
