From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.datalad: defer shell integration to module
Date: Tue, 29 Dec 2026 19:50:31 +0000
Message-ID: <609080.patch.073009a9a656@nixpkgs.nixlore.dev>
In-Reply-To: <609080@nixpkgs.nixlore.dev>
References: <609080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609080/commits/073009a9a656d6c12cfbb013b76deee5073cf08b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datalad/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/datalad/default.nix b/pkgs/development/python-modules/datalad/default.nix
index 63d808f59c02..168744897115 100644
--- a/pkgs/development/python-modules/datalad/default.nix
+++ b/pkgs/development/python-modules/datalad/default.nix
@@ -115,9 +115,6 @@ buildPythonPackage (finalAttrs: {
   };
 
   postInstall = ''
-    installShellCompletion --cmd datalad \
-      --bash <($out/bin/datalad shell-completion) \
-      --zsh  <($out/bin/datalad shell-completion)
     wrapProgram $out/bin/datalad \
       --prefix PATH : "${git-annex}/bin" \
       --prefix PYTHONPATH : "$PYTHONPATH"
