From: "otakutyrant" <otakutyrant@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wayshot: guard completion installation by feature
Date: Sun, 20 Dec 2026 13:09:37 +0000
Message-ID: <605062.patch.54da6ef9bd8d@nixpkgs.nixlore.dev>
In-Reply-To: <605062@nixpkgs.nixlore.dev>
References: <605062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605062/commits/54da6ef9bd8db481e0d0b9f9aa8a74623eb54a2b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
(cherry picked from commit a884ab3014e10e3781789982770e66e899d5c5a0)
---
 pkgs/by-name/wa/wayshot/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/wayshot/package.nix b/pkgs/by-name/wa/wayshot/package.nix
index 9accfdf9e7c6..2a0cff68c327 100644
--- a/pkgs/by-name/wa/wayshot/package.nix
+++ b/pkgs/by-name/wa/wayshot/package.nix
@@ -59,7 +59,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = ''
     installManPage docs/wayshot.1.gz docs/wayshot.5.gz docs/wayshot.7.gz
   ''
-  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+  + lib.optionalString (completionsSupport && stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd wayshot \
       --bash <($out/bin/wayshot --completions bash) \
       --fish <($out/bin/wayshot --completions fish) \
