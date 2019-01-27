From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] go_1_9: mark as insecure (see the parent commit)
Date: Sun, 27 Jan 2019 03:00:00 +0000
Message-ID: <54658.patch.a687ef973990@nixpkgs.nixlore.dev>
In-Reply-To: <54658@nixpkgs.nixlore.dev>
References: <54658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54658/commits/a687ef973990cbde6dd350a8db54deb86a4c5d83
X-GitHub-Login: allowthere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream only supports two latest releases.
https://github.com/golang/go/issues/29903#issuecomment-457307356
---
 pkgs/development/compilers/go/1.9.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/go/1.9.nix b/pkgs/development/compilers/go/1.9.nix
index 799e047a60e8..9d8b2089b4a0 100644
--- a/pkgs/development/compilers/go/1.9.nix
+++ b/pkgs/development/compilers/go/1.9.nix
@@ -174,6 +174,7 @@ stdenv.mkDerivation rec {
   disallowedReferences = [ go_bootstrap ];
 
   meta = with stdenv.lib; {
+    knownVulnerabilities = [ "CVE-2019-6486" ];
     branch = "1.9";
     homepage = http://golang.org/;
     description = "The Go Programming language";
