From: "hyperfekt" <git@hyperfekt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fish: prevent fish from generating completions on first run
Date: Tue, 28 Apr 2020 12:15:10 +0000
Message-ID: <86202.patch.c0fe9d609df7@nixpkgs.nixlore.dev>
In-Reply-To: <86202@nixpkgs.nixlore.dev>
References: <86202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86202/commits/c0fe9d609df757bf3666978e6c1cc4b2946c0561
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fish.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index 87f6816e4ac0..48b324a0fe83 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -178,6 +178,10 @@ in
         set -l post (string join0 $fish_complete_path | string match --regex "[^\x00]*generated_completions.*" | string split0 | string match -er ".")
         set fish_complete_path $prev "/etc/fish/generated_completions" $post
       end
+      # prevent fish from generating completions on first run
+      if not test -d $__fish_user_data_dir/generated_completions
+        ${pkgs.coreutils}/bin/mkdir $__fish_user_data_dir/generated_completions
+      end
     '';
 
     environment.etc."fish/generated_completions".source =
