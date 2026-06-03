From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/30] cddlc: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:03:48 +0000
Message-ID: <527421.patch.c452587acebc@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/c452587acebc6f9e5203209fee3604ee583a50a2
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cddlc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cd/cddlc/package.nix b/pkgs/by-name/cd/cddlc/package.nix
index 075f392873cc..9732c8e0ecc7 100644
--- a/pkgs/by-name/cd/cddlc/package.nix
+++ b/pkgs/by-name/cd/cddlc/package.nix
@@ -1,11 +1,13 @@
 {
   lib,
   bundlerApp,
+  ruby_3_4,
   bundlerUpdateScript,
 }:
 
 bundlerApp {
   pname = "cddlc";
+  ruby = ruby_3_4;
 
   gemdir = ./.;
 
