From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/29] goPackages.fs: init at 2788f0dbd16903de03cb8186e5c7d97b69ad387b
Date: Thu, 02 Jun 2016 00:12:15 +0000
Message-ID: <15914.patch.f73d45f583c6@nixpkgs.nixlore.dev>
In-Reply-To: <15914@nixpkgs.nixlore.dev>
References: <15914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15914/commits/f73d45f583c66b0f7736e2a4387f397ac92dc047
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index b10ba4804d08..39ee2613ba82 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -2445,6 +2445,13 @@ let
     ];
   };
 
+  fs = buildFromGitHub rec {
+    rev    = "2788f0dbd16903de03cb8186e5c7d97b69ad387b";
+    owner  = "kr";
+    repo   = "fs";
+    sha256 = "1c0fipl4rsh0v5liq1ska1dl83v3llab4k6lm8mvrx9c4dyp71ly";
+  };
+
   gx = buildFromGitHub rec {
     rev    = "v${version}";
     version = "0.7.0";
