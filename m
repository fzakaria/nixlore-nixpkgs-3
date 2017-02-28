From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mhddfs: use fputs instead of fprintf
Date: Tue, 28 Feb 2017 14:09:31 +0000
Message-ID: <23276.patch.584d95a4cd04@nixpkgs.nixlore.dev>
In-Reply-To: <23276@nixpkgs.nixlore.dev>
References: <23276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23276/commits/584d95a4cd048aeefb03e8efd6636fb8a95bf70e
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/mhddfs/fix-format-security-error.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/mhddfs/fix-format-security-error.patch b/pkgs/tools/filesystems/mhddfs/fix-format-security-error.patch
index 2586b22d5553..35e58cf0ce9e 100644
--- a/pkgs/tools/filesystems/mhddfs/fix-format-security-error.patch
+++ b/pkgs/tools/filesystems/mhddfs/fix-format-security-error.patch
@@ -5,7 +5,7 @@
  		" see fusermount(1) for information about other options\n"
  		"";
 -	fprintf(to, usage);
-+	fprintf(to,"%s", usage);
++	fputs(usage, to);
  	if (to==stdout) exit(0);
  	exit(-1);
  }
