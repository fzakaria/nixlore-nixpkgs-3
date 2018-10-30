From: "volth" <volth@volth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] [cpan2nix] perlPackages.CatalystPluginCache: cleanup
Date: Tue, 30 Oct 2018 07:56:07 +0000
Message-ID: <49439.patch.7795714afde6@nixpkgs.nixlore.dev>
In-Reply-To: <49439@nixpkgs.nixlore.dev>
References: <49439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49439/commits/7795714afde6d4a049e0dac68e0b047ac08ff99e
X-GitHub-Login: vidurathegeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 601a162d5d85..ed60cdf3fd29 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -1424,7 +1424,7 @@ let self = _self // overrides; _self = with self; {
       sha256 = "1q23aipvrl888h06ldr4mmjbykz0j4rqwipxg1jv094kki2fspr9";
     };
     buildInputs = [ TestDeep TestException ];
-    propagatedBuildInputs = [ CatalystRuntime MROCompat TaskWeaken ];
+    propagatedBuildInputs = [ CatalystRuntime ];
     meta = {
       description = "Flexible caching support for Catalyst";
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
