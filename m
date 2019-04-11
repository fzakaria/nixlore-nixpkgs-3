From: "Christopher A. Williamson" <home@chrisaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add ipset to dependencies for sshguard
Date: Thu, 11 Apr 2019 12:42:56 +0000
Message-ID: <59308.patch.3e7c6dcaf9fe@nixpkgs.nixlore.dev>
In-Reply-To: <59308@nixpkgs.nixlore.dev>
References: <59308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59308/commits/3e7c6dcaf9fe604db174c808e2eb5c0782dc3d06
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change simply adds ipset to the list of buildInputs for sshguard since this is essential for the application to start and function properly.
---
 pkgs/tools/security/sshguard/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/sshguard/default.nix b/pkgs/tools/security/sshguard/default.nix
index 4774e5cef139..bb9a6270e8b7 100644
--- a/pkgs/tools/security/sshguard/default.nix
+++ b/pkgs/tools/security/sshguard/default.nix
@@ -11,6 +11,7 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  buildInputs = [ ipset ];
   nativeBuildInputs = [ autoreconfHook yacc flex ];
 
   configureFlags = [ "--sysconfdir=/etc" ];
