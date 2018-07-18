From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] [coreutils] assert not msvcrt.
Date: Wed, 18 Jul 2018 02:35:53 +0000
Message-ID: <43710.patch.84438783f2b0@nixpkgs.nixlore.dev>
In-Reply-To: <43710@nixpkgs.nixlore.dev>
References: <43710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43710/commits/84438783f2b004b0dc04f79b1605fe290335cb37
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/coreutils/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
index 589c58d0acc0..b13ba656a8a9 100644
--- a/pkgs/tools/misc/coreutils/default.nix
+++ b/pkgs/tools/misc/coreutils/default.nix
@@ -10,6 +10,7 @@
 
 assert aclSupport -> acl != null;
 assert selinuxSupport -> libselinux != null && libsepol != null;
+assert hostPlatform.libc != "msvcrt";
 
 with lib;
 
