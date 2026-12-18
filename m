From: "royce-c" <114127058+royce-c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/home-assistant: fix preferLocalBuild typo
Date: Fri, 18 Dec 2026 23:23:40 +0000
Message-ID: <604443.patch.a38167e14d73@nixpkgs.nixlore.dev>
In-Reply-To: <604443@nixpkgs.nixlore.dev>
References: <604443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604443/commits/a38167e14d7349ae3fe79e6520ae10bc4b86d831
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 43dc22b91e290bb5986934f5f19fd6e54f3d7e11)
---
 nixos/modules/services/home-automation/home-assistant.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index 93f0cce69f60..d7adc725c4a5 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -59,7 +59,7 @@ let
     fn: yaml:
     pkgs.runCommand fn
       {
-        preferLocalBuilds = true;
+        preferLocalBuild = true;
       }
       ''
         cp ${format.generate fn yaml} $out
