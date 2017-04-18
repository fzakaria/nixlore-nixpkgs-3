From: =?utf-8?q?James_=E2=80=98Twey=E2=80=99_Kay?= <twey@twey.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-lfs: add homepage, license, and description
Date: Tue, 18 Apr 2017 17:56:57 +0000
Message-ID: <25004.patch.0830df6239e4@nixpkgs.nixlore.dev>
In-Reply-To: <25004@nixpkgs.nixlore.dev>
References: <25004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25004/commits/0830df6239e4aa2cf365ead587e43aabac9811ea
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/git-lfs/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-lfs/default.nix b/pkgs/applications/version-management/git-lfs/default.nix
index 3f77070417ba..f543471126f9 100644
--- a/pkgs/applications/version-management/git-lfs/default.nix
+++ b/pkgs/applications/version-management/git-lfs/default.nix
@@ -24,5 +24,10 @@ buildGoPackage rec {
     rm -v $bin/bin/{man,script,genmakefile}
   '';
 
-  maintainers = [ lib.maintainers.twey ];
+  meta = {
+    description = "Git extension for versioning large files";
+    homepage    = https://git-lfs.github.com/;
+    license     = [ lib.licenses.mit ];
+    maintainers = [ lib.maintainers.twey ];
+  };
 }
