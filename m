From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] rubygems.grpc: fix build with gcc8
Date: Sat, 07 Sep 2019 07:06:03 +0000
Message-ID: <68244.patch.55022869eb55@nixpkgs.nixlore.dev>
In-Reply-To: <68244@nixpkgs.nixlore.dev>
References: <68244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68244/commits/55022869eb554725be89c59a9bad34b414dbea62
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem-config/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 846305fa130e..8656a3c0ef02 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -209,6 +209,7 @@ in
       "-Wno-error=cast-function-type"
       "-Wno-error=class-memaccess"
       "-Wno-error=ignored-qualifiers"
+      "-Wno-error=tautological-compare"
     ];
     dontBuild = false;
     postPatch = ''
