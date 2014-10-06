From: "wmertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] setup-etc.pl: Fail when symlink/rename fails
Date: Mon, 06 Oct 2014 06:01:54 +0000
Message-ID: <4394.patch.36641d9e69fd@nixpkgs.nixlore.dev>
In-Reply-To: <4394@nixpkgs.nixlore.dev>
References: <4394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4394/commits/36641d9e69fddbd1e17f297a5fd0fa27332eab8c
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When atomicSymlink can't symlink or rename, it should return failure. This is then handled with `... or die` and `... or warn`
---
 nixos/modules/system/etc/setup-etc.pl | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
index d7e15eccefcd..89a49b972ff9 100644
--- a/nixos/modules/system/etc/setup-etc.pl
+++ b/nixos/modules/system/etc/setup-etc.pl
@@ -12,8 +12,8 @@ sub atomicSymlink {
     my ($source, $target) = @_;
     my $tmp = "$target.tmp";
     unlink $tmp;
-    symlink $source, $tmp or return 1;
-    rename $tmp, $target or return 1;
+    symlink $source, $tmp or return 0;
+    rename $tmp, $target or return 0;
     return 1;
 }
 
