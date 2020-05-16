From: "Scott Hamilton" <sgn.hamilton@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] all-packages.nix: added otpgen callPackage
Date: Sat, 16 May 2020 17:13:10 +0000
Message-ID: <87959.patch.ce63414cf5a1@nixpkgs.nixlore.dev>
In-Reply-To: <87959@nixpkgs.nixlore.dev>
References: <87959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87959/commits/ce63414cf5a199b810323d340078c91170b7d502
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0db4b476682f..ba7a8b46dcf9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5740,6 +5740,8 @@ in
 
   otpw = callPackage ../os-specific/linux/otpw { };
 
+  otpgen = libsForQt5.callPackage ../tools/security/otpgen {};
+
   overcommit = callPackage ../development/tools/overcommit { };
 
   overmind = callPackage ../applications/misc/overmind { };
