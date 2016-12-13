From: "Maarten Hoogendoorn" <maarten@moretea.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] kubernetes vm test: make dig and netcat available
Date: Tue, 13 Dec 2016 14:27:55 +0000
Message-ID: <21125.patch.9f892de069b5@nixpkgs.nixlore.dev>
In-Reply-To: <21125@nixpkgs.nixlore.dev>
References: <21125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21125/commits/9f892de069b5dbe4edc94e6f1142eccda34be991
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dig could not be found in the test cases. Adding it as a global package
fixes this.
---
 nixos/tests/kubernetes.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/kubernetes.nix b/nixos/tests/kubernetes.nix
index 273bd3c80c19..dcd25e211971 100644
--- a/nixos/tests/kubernetes.nix
+++ b/nixos/tests/kubernetes.nix
@@ -59,6 +59,7 @@ in {
             virtualisation.diskSize = 2048;
 
             programs.bash.enableCompletion = true;
+            environment.systemPackages = with pkgs; [ netcat bind ];
 
             services.kubernetes.roles = ["master" "node"];
             virtualisation.docker.extraOptions = "--iptables=false --ip-masq=false -b cbr0";
