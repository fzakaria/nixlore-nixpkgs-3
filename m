From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/35] rubyPackages.jmespath: fix meta.mainProgram
Date: Tue, 29 Dec 2026 04:56:26 +0000
Message-ID: <608806.patch.0cb967b753b4@nixpkgs.nixlore.dev>
In-Reply-To: <608806@nixpkgs.nixlore.dev>
References: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806/commits/0cb967b753b43fa9d54fbbedf91ec2985fc70ebc
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/development/ruby-modules/gem-config/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 5f3529d48567..678e6d122fb9 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -797,6 +797,10 @@ in
     buildInputs = [ bashNonInteractive ];
   };
 
+  jmespath = attrs: {
+    meta.mainProgram = "jmespath.rb";
+  };
+
   execjs = attrs: {
     propagatedBuildInputs = [ nodejs-slim.libv8 ];
   };
