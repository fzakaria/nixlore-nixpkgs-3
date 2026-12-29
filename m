From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/35] rubyPackages.diff-lcs: fix meta.mainProgram
Date: Tue, 29 Dec 2026 04:56:25 +0000
Message-ID: <608806.patch.99f1b2a6c26f@nixpkgs.nixlore.dev>
In-Reply-To: <608806@nixpkgs.nixlore.dev>
References: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806/commits/99f1b2a6c26f28a11c90da40d91dc15cbf6a7561
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/development/ruby-modules/gem-config/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 8466de639d5b..5f3529d48567 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -322,6 +322,10 @@ in
     '';
   };
 
+  "diff-lcs" = attrs: {
+    meta.mainProgram = "ldiff";
+  };
+
   digest-sha3 = attrs: {
     hardeningDisable = [ "format" ];
   };
