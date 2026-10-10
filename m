From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] gitweb: do not take meta.outputsToInstall from git
Date: Sat, 10 Oct 2026 20:49:54 +0000
Message-ID: <572595.patch.04ff17f977b4@nixpkgs.nixlore.dev>
In-Reply-To: <572595@nixpkgs.nixlore.dev>
References: <572595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572595/commits/04ff17f977b48a04afeb85d639916e1ffd068f8c
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gitweb copies the meta of git, but it is a buildEnv with only an out
output. When git names one of its other outputs in outputsToInstall,
check-meta refuses to evaluate gitweb. Leave that attribute out, so
that gitweb installs its own output.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/gi/gitweb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitweb/package.nix b/pkgs/by-name/gi/gitweb/package.nix
index 1fe1b6560df8..4a0e51f0d5d8 100644
--- a/pkgs/by-name/gi/gitweb/package.nix
+++ b/pkgs/by-name/gi/gitweb/package.nix
@@ -27,7 +27,7 @@ buildEnv {
   ignoreCollisions = true;
   paths = lib.optional gitwebTheme gitwebThemeSrc ++ [ "${git}/share/gitweb" ];
 
-  meta = git.meta // {
+  meta = removeAttrs git.meta [ "outputsToInstall" ] // {
     maintainers = [ ];
   };
 }
