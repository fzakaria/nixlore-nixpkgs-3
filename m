From: "Iavael" <905853+iavael@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [home-manager] Harmonize bash-completion path with upstream flake
Date: Thu, 24 Dec 2026 20:38:04 +0000
Message-ID: <607031.patch.c671d907d7c4@nixpkgs.nixlore.dev>
In-Reply-To: <607031@nixpkgs.nixlore.dev>
References: <607031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607031/commits/c671d907d7c4b6109ee1d0578d58da687a76ab1f
X-GitHub-Login: iavael
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/home-manager/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ho/home-manager/package.nix b/pkgs/by-name/ho/home-manager/package.nix
index 031f25b584fb..3796864cf675 100644
--- a/pkgs/by-name/ho/home-manager/package.nix
+++ b/pkgs/by-name/ho/home-manager/package.nix
@@ -43,7 +43,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     install -D -m755 lib/bash/home-manager.sh $out/share/bash/home-manager.sh
 
     installShellCompletion --cmd home-manager \
-      --bash home-manager/completion.bash \
+      --bash --name home-manager home-manager/completion.bash \
       --fish home-manager/completion.fish \
       --zsh home-manager/completion.zsh
 
