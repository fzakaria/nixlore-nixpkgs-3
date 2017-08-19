From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nginx: enable stream support by default
Date: Sat, 19 Aug 2017 22:38:51 +0000
Message-ID: <28417.patch.731993ea95cd@nixpkgs.nixlore.dev>
In-Reply-To: <28417@nixpkgs.nixlore.dev>
References: <28417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28417/commits/731993ea95cdd021651852a6a354bf1365e452b0
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TCP proxying should be a default feature of nginx
---
 pkgs/servers/http/nginx/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index 0f467efc26a5..c79bbc989bc8 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, fetchFromGitHub, openssl, zlib, pcre, libxml2, libxslt, expat
 , gd, geoip
-, withStream ? false
+, withStream ? true
 , withMail ? false
 , modules ? []
 , hardening ? true
