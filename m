From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/35] rubyPackages.certified: fix meta.mainProgram
Date: Tue, 29 Dec 2026 04:56:23 +0000
Message-ID: <608806.patch.5e99cc346e6b@nixpkgs.nixlore.dev>
In-Reply-To: <608806@nixpkgs.nixlore.dev>
References: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806/commits/5e99cc346e6b31de2045a312fd982fceb5b26c8c
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/development/ruby-modules/gem-config/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 7a8e3b8f6a5f..79d461060662 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -220,6 +220,7 @@ in
   };
 
   certified = attrs: {
+    meta.mainProgram = "certified-update";
     postInstall = ''
       installPath=$(cat $out/nix-support/gem-meta/install-path)
       rm $installPath/certs/ca-bundle.crt
