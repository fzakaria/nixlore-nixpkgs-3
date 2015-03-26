From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages: notmuch: fix sourceRoot so that one can use overrides in top-level notmuch and still have this work
Date: Thu, 26 Mar 2015 13:00:21 +0000
Message-ID: <6994.patch.6258728318fe@nixpkgs.nixlore.dev>
In-Reply-To: <6994@nixpkgs.nixlore.dev>
References: <6994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6994/commits/6258728318fe55faef64285e614fe97edc7b9111
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c01b3b59ee0f..bdc3be08bc8d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6885,7 +6885,7 @@ let
 
     src = pkgs.notmuch.src;
 
-    sourceRoot = "${pkgs.notmuch.name}/bindings/python";
+    sourceRoot = "${pkgs.notmuch.src.name}/bindings/python";
 
     buildInputs = with self; [ python pkgs.notmuch ];
 
