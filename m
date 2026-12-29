From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/35] rubyPackages.cocoapods: fix meta.mainProgram
Date: Tue, 29 Dec 2026 04:56:24 +0000
Message-ID: <608806.patch.5004650b1a53@nixpkgs.nixlore.dev>
In-Reply-To: <608806@nixpkgs.nixlore.dev>
References: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806/commits/5004650b1a5368970d5fb5323946785c89ac2275
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/development/ruby-modules/gem-config/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 79d461060662..8466de639d5b 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -247,6 +247,10 @@ in
     buildInputs = [ protobuf ];
   };
 
+  cocoapods = attrs: {
+    meta.mainProgram = "pod";
+  };
+
   cocoapods-acknowledgements = attrs: {
     dependencies = attrs.dependencies ++ [ "cocoapods" ];
   };
