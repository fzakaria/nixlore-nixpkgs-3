From: "Michael Stone" <mistone@akamai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] darwin: WWWCurl: fix CURL_DID_MEMORY_FUNC_TYPEDEFS build error
Date: Sun, 31 Jul 2016 20:07:38 +0000
Message-ID: <17413.patch.ea67c9ce1c33@nixpkgs.nixlore.dev>
In-Reply-To: <17413@nixpkgs.nixlore.dev>
References: <17413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17413/commits/ea67c9ce1c33c4b76691379169c8996a39fcffa0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply the patch from

  https://github.com/szbalint/WWW--Curl/issues/16#issuecomment-222556096
---
 pkgs/top-level/perl-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index d746a45753c9..6e62e7c5bd38 100644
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
