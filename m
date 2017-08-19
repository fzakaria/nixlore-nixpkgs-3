From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nginx: remove deprecated ipv6 compile flag
Date: Sat, 19 Aug 2017 22:38:47 +0000
Message-ID: <28417.patch.fd4555296e59@nixpkgs.nixlore.dev>
In-Reply-To: <28417@nixpkgs.nixlore.dev>
References: <28417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28417/commits/fd4555296e593178ce9f6d0f5d316d4caaf6f257
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build process for both mainline and stable print a warning that
"--with-ipv6" is deprecated
---
 pkgs/servers/http/nginx/generic.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index dfde20452723..a9d84ac144d2 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -39,7 +39,6 @@ stdenv.mkDerivation {
     "--with-http_secure_link_module"
     "--with-http_degradation_module"
     "--with-http_stub_status_module"
-    "--with-ipv6"
     # Install destination problems
     # "--with-http_perl_module"
   ] ++ optional withStream "--with-stream"
