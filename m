From: =?utf-8?q?Bastian_K=C3=B6cher?= <git@kchr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copyFileFromHost: Adds support for binary files
Date: Thu, 23 Nov 2017 16:03:33 +0000
Message-ID: <31978.patch.c0fafba46bb9@nixpkgs.nixlore.dev>
In-Reply-To: <31978@nixpkgs.nixlore.dev>
References: <31978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31978/commits/c0fafba46bb985532d62661e37fa7edca2e9ada8
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/Machine.pm | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/test-driver/Machine.pm b/nixos/lib/test-driver/Machine.pm
index a7ed5d1faa38..97ee909c684c 100644
--- a/nixos/lib/test-driver/Machine.pm
+++ b/nixos/lib/test-driver/Machine.pm
@@ -640,9 +640,9 @@ sub waitForWindow {
 
 sub copyFileFromHost {
     my ($self, $from, $to) = @_;
-    my $s = `cat $from` or die;
+    my $s = `base64 $from` or die;
     $s =~ s/'/'\\''/g;
-    $self->mustSucceed("echo '$s' > $to");
+    $self->mustSucceed("echo '$s' | base64 -d > $to");
 }
 
 
