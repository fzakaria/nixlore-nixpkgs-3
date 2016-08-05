From: "Michael Stone" <mistone@akamai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin: WWWCurl: fix CURL_DID_MEMORY_FUNC_TYPEDEFS build error
Date: Fri, 05 Aug 2016 22:53:36 +0000
Message-ID: <17548.patch.3b1c24296a5a@nixpkgs.nixlore.dev>
In-Reply-To: <17548@nixpkgs.nixlore.dev>
References: <17548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17548/commits/3b1c24296a5acb39dde93934474521109e51f009
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply the patch from

  https://github.com/szbalint/WWW--Curl/issues/16#issuecomment-222556096
---
 pkgs/top-level/perl-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 95a762df33ee..dd89a7c658c1 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -14116,6 +14116,7 @@ let self = _self // overrides; _self = with self; {
     preConfigure =
       ''
         substituteInPlace Makefile.PL --replace '"cpp"' '"gcc -E"'
+        substituteInPlace Makefile.PL --replace '_LASTENTRY\z' '_LASTENTRY\z|CURL_DID_MEMORY_FUNC_TYPEDEFS\z'
       '';
     doCheck = false; # performs network access
   };
