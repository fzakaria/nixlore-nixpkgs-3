From: "Pavan Rikhi" <pavan.rikhi+agit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samba3_light: fix package
Date: Sun, 04 Jan 2015 07:53:56 +0000
Message-ID: <5570.patch.d926582bd1d3@nixpkgs.nixlore.dev>
In-Reply-To: <5570@nixpkgs.nixlore.dev>
References: <5570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5570/commits/d926582bd1d3ed853365357fdb019c59ac0911ea
X-GitHub-Login: prikhi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ffa6d86d55b2..872f9b9355e4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7916,7 +7916,7 @@ let
   smbclient = samba;
 
   # A lightweight Samba 3, useful for non-Linux-based OSes.
-  samba3_light = lowPrio samba3.override {
+  samba3_light = lowPrio (samba3.override {
     pam = null;
     fam = null;
     cups = null;
@@ -7924,7 +7924,7 @@ let
     openldap = null;
     # libunwind 1.0.1 is not ported to GNU/Hurd.
     libunwind = null;
-  };
+  });
 
   samba4_light = lowPrio (samba4.override {
     # source3/wscript optionals
