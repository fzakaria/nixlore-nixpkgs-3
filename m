From: "Thomas Kim Pham" <thomas.pham@ithings.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] change derivation name construction
Date: Wed, 06 Mar 2019 21:00:02 +0000
Message-ID: <56986.patch.6967c0e26886@nixpkgs.nixlore.dev>
In-Reply-To: <56986@nixpkgs.nixlore.dev>
References: <56986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56986/commits/6967c0e26886f9b97285017f79385bdbc1b8aa69
X-GitHub-Login: thpham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/azure-agent.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/azure-agent.nix b/nixos/modules/virtualisation/azure-agent.nix
index efe8a2802118..d1322dc7e80c 100644
--- a/nixos/modules/virtualisation/azure-agent.nix
+++ b/nixos/modules/virtualisation/azure-agent.nix
@@ -7,7 +7,7 @@ let
   cfg = config.virtualisation.azure.agent;
 
   waagent = with pkgs; stdenv.mkDerivation rec {
-    name = "waagent-2.2";
+    pname = "waagent";
     version = "2.2.36";
     src = pkgs.fetchFromGitHub {
       owner = "Azure";
