From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/44] Internalize the recursion over the set of all packages.
Date: Thu, 17 Mar 2016 21:36:04 +0000
Message-ID: <14000.patch.5783f66bc838@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000/commits/5783f66bc838317bbd6b78e22eb12bac958c25b1
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index ae0d38fc7afb..6370bf57e139 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -124,7 +124,9 @@ let
       stdenvDefault = (import ./stdenv.nix topLevelArguments) {} pkgs;
 
       selfArgs = topLevelArguments // { inherit pkgsWithOverrides; };
-      self = (import ./all-packages.nix selfArgs) self pkgs;
+      self =
+        let res = import ./all-packages.nix selfArgs res pkgs;
+        in res;
 
       aliases = super: import ./aliases.nix super;
 
