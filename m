From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/35] rubyPackages.ruby_parser: fix meta.mainProgram
Date: Tue, 29 Dec 2026 04:56:28 +0000
Message-ID: <608806.patch.65e443e85def@nixpkgs.nixlore.dev>
In-Reply-To: <608806@nixpkgs.nixlore.dev>
References: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806/commits/65e443e85def0f16f0c0e83edd5138b22d565e22
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/development/ruby-modules/gem-config/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 8f4605ede20c..92a37fb2f134 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -1188,6 +1188,10 @@ in
     meta.mainProgram = "r2r_show";
   };
 
+  ruby_parser = attrs: {
+    meta.mainProgram = "ruby_parse";
+  };
+
   ruby-libvirt = attrs: {
     nativeBuildInputs = [ pkg-config ];
     buildInputs = [ libvirt ];
