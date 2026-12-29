From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/35] rubyPackages.ruby2ruby: fix meta.mainProgram
Date: Tue, 29 Dec 2026 04:56:27 +0000
Message-ID: <608806.patch.893056c52aac@nixpkgs.nixlore.dev>
In-Reply-To: <608806@nixpkgs.nixlore.dev>
References: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806/commits/893056c52aac61ab8d6ee38559ff62d657ca8906
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/development/ruby-modules/gem-config/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 678e6d122fb9..8f4605ede20c 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -1184,6 +1184,10 @@ in
     meta.mainProgram = "rspec";
   };
 
+  ruby2ruby = attrs: {
+    meta.mainProgram = "r2r_show";
+  };
+
   ruby-libvirt = attrs: {
     nativeBuildInputs = [ pkg-config ];
     buildInputs = [ libvirt ];
