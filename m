From: "Sarah Brofeldt" <sbrofeldt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/kubernetes: kubernetes apiserver addr
Date: Tue, 12 Jun 2018 09:29:12 +0000
Message-ID: <41882.patch.e6553d12c170@nixpkgs.nixlore.dev>
In-Reply-To: <41882@nixpkgs.nixlore.dev>
References: <41882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41882/commits/e6553d12c170f6a0ee169db82c198abf6af10c0f
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kubernetes/base.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/kubernetes/base.nix b/nixos/tests/kubernetes/base.nix
index e4bc5b326d34..47b2b54e6e87 100644
--- a/nixos/tests/kubernetes/base.nix
+++ b/nixos/tests/kubernetes/base.nix
@@ -50,6 +50,7 @@ let
               };
               services.flannel.iface = "eth1";
               services.kubernetes.apiserver.advertiseAddress = master.ip;
+              services.kubernetes.apiserver.address = master.ip;
             }
             (optionalAttrs (any (role: role == "master") machine.roles) {
               networking.firewall.allowedTCPPorts = [
