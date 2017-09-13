From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] jetbrains: fix indentation in update.pl
Date: Wed, 13 Sep 2017 13:39:17 +0000
Message-ID: <29312.patch.0cb16ded8b9f@nixpkgs.nixlore.dev>
In-Reply-To: <29312@nixpkgs.nixlore.dev>
References: <29312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29312/commits/0cb16ded8b9fd077ace2d64951eb4e3780ae5a45
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/update.pl | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/update.pl b/pkgs/applications/editors/jetbrains/update.pl
index 433d26b3309e..5cb3a04b997c 100755
--- a/pkgs/applications/editors/jetbrains/update.pl
+++ b/pkgs/applications/editors/jetbrains/update.pl
@@ -70,8 +70,8 @@ sub update_nix_block {
         unless ( $sha256 ) {
           my $full_version = $latest_versions{"full1_" . $channel};
           $url =~ s/$version_string/$full_version/;
-	  ($sha256) = get("$url.sha256") =~ /^([0-9a-f]{64})/;
-	  $version_string = $full_version;
+          ($sha256) = get("$url.sha256") =~ /^([0-9a-f]{64})/;
+          $version_string = $full_version;
         }
         die "invalid sha256 in $url.sha256" unless $sha256;
         $block =~ s#version\s*=\s*"([^"]+)".+$#version = "$version_string"; /* updated by script */#m;
