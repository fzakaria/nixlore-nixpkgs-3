From: "otakutyrant" <otakutyrant@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wayshot: install Nushell completion and add maintainer
Date: Sun, 20 Dec 2026 13:09:36 +0000
Message-ID: <605062.patch.1daa8b1bf693@nixpkgs.nixlore.dev>
In-Reply-To: <605062@nixpkgs.nixlore.dev>
References: <605062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605062/commits/1daa8b1bf693594f2f56eace53f5eaaa83f6c24e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
(cherry picked from commit 45e5e9453f6a9a26f848ff5137a0d6d0607204b7)
---
 pkgs/by-name/wa/wayshot/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/wayshot/package.nix b/pkgs/by-name/wa/wayshot/package.nix
index 92beed983490..9accfdf9e7c6 100644
--- a/pkgs/by-name/wa/wayshot/package.nix
+++ b/pkgs/by-name/wa/wayshot/package.nix
@@ -63,7 +63,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellCompletion --cmd wayshot \
       --bash <($out/bin/wayshot --completions bash) \
       --fish <($out/bin/wayshot --completions fish) \
-      --zsh <($out/bin/wayshot --completions zsh)
+      --zsh <($out/bin/wayshot --completions zsh) \
+      --nushell <($out/bin/wayshot --completions nushell)
   '';
 
   passthru.updateScript = nix-update-script { };
@@ -75,6 +76,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       id3v1669
       Subserial
+      otakutyrant
     ];
     platforms = lib.platforms.linux;
     mainProgram = "wayshot";
