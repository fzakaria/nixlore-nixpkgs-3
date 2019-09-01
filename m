From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: exfat-nofuse building failure for linux 5
Date: Sun, 01 Sep 2019 10:57:17 +0000
Message-ID: <57063.c526908363@nixpkgs.nixlore.dev>
In-Reply-To: <57063@nixpkgs.nixlore.dev>
References: <57063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57063#issuecomment-526908363
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding
```patch
diff --git a/pkgs/os-specific/linux/exfat/default.nix b/pkgs/os-specific/linux/exfat/default.nix
index 036cd3f28a1..64c0560ba80 100644
--- a/pkgs/os-specific/linux/exfat/default.nix
+++ b/pkgs/os-specific/linux/exfat/default.nix
@@ -28,6 +28,12 @@ stdenv.mkDerivation rec {
   '';
 
   patches = [
+    # Fix compilation error on Linux 5.
+    (fetchpatch {
+      url = https://github.com/barrybingo/exfat-nofuse/commit/8b59e1f338fdd87f1d5a9db2a119a3745bb467d5.patch;
+      sha256 = "1ldra9zn45wk8xlr688csjr9z4m2zkfllaf47p6issmz875s1wca";
+    })
+
     # fix compile-errors in 4.18 and 4.20
     # ref: https://github.com/dorimanx/exfat-nofuse/pull/137
     (fetchpatch {
```
might work.

Edit: Tried a build with this patch and it didn't seem to work completely, the patch is probably adjusted for the barrybingo repo.

CC: @makefu
