From: "janus" <janus@xn--kn-1ia.guru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] FreeBSD: use clang37
Date: Wed, 04 Nov 2015 02:00:12 +0000
Message-ID: <10816.patch.2d00f2723076@nixpkgs.nixlore.dev>
In-Reply-To: <10816@nixpkgs.nixlore.dev>
References: <10816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10816/commits/2d00f27230764ed8be9ddff575d64e773ea84d62
X-GitHub-Login: ysangkok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/native/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/stdenv/native/default.nix b/pkgs/stdenv/native/default.nix
index 93d1c7e971c2..2a1acba41bb1 100644
--- a/pkgs/stdenv/native/default.nix
+++ b/pkgs/stdenv/native/default.nix
@@ -27,6 +27,8 @@ rec {
 
     alias patch=gpatch # pcre relied on this for patching binary files
 
+    alias cc=clang37
+
     # we need GNU cp for --reflink, need to alias all of coreutils
     alias basename=gbasename
     alias cat=gcat
