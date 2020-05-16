From: "Scott Hamilton" <sgn.hamilton@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] all-packages.nix: added otpgen callPackage in lexical order
Date: Sat, 16 May 2020 17:21:14 +0000
Message-ID: <87963.patch.3c7772db66a5@nixpkgs.nixlore.dev>
In-Reply-To: <87963@nixpkgs.nixlore.dev>
References: <87963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87963/commits/3c7772db66a5f58033a161789e766862dbe2414c
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0db4b476682f..3e862910b97c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5738,6 +5738,8 @@ in
 
   otfcc = callPackage ../tools/misc/otfcc { };
 
+  otpgen = libsForQt5.callPackage ../tools/security/otpgen {};
+
   otpw = callPackage ../os-specific/linux/otpw { };
 
   overcommit = callPackage ../development/tools/overcommit { };
