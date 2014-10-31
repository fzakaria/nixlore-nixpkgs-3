From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mbox does not support i686
Date: Fri, 31 Oct 2014 15:50:03 +0000
Message-ID: <4755.patch.6b7eda4ddce5@nixpkgs.nixlore.dev>
In-Reply-To: <4755@nixpkgs.nixlore.dev>
References: <4755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4755/commits/6b7eda4ddce54f5a102bcbcf1b30b7a782a0ffeb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/mbox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/mbox/default.nix b/pkgs/tools/security/mbox/default.nix
index 7034d69d0e7c..732cf7046610 100644
--- a/pkgs/tools/security/mbox/default.nix
+++ b/pkgs/tools/security/mbox/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation {
       homepage = http://pdos.csail.mit.edu/mbox/;
       maintainers = with maintainers; [ emery ];
       license = licenses.bsd3;
-      platforms = platforms.linux;
+      platforms = [ "x86_64-linux" ];
     };
 
-}
\ No newline at end of file
+}
