From: "Chris Martin" <ch.martin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] riemann-health service: add procps to path (#19237)
Date: Wed, 05 Oct 2016 14:54:41 +0000
Message-ID: <19262.patch.57023aba3d77@nixpkgs.nixlore.dev>
In-Reply-To: <19262@nixpkgs.nixlore.dev>
References: <19262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19262/commits/57023aba3d77f3e336ea56627751eceaf00155a9
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/riemann-tools.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/monitoring/riemann-tools.nix b/nixos/modules/services/monitoring/riemann-tools.nix
index ce277f09464a..de858813a762 100644
--- a/nixos/modules/services/monitoring/riemann-tools.nix
+++ b/nixos/modules/services/monitoring/riemann-tools.nix
@@ -50,6 +50,7 @@ in {
 
     systemd.services.riemann-health = {
       wantedBy = [ "multi-user.target" ];
+      path = [ procps ];
       serviceConfig = {
         User = "riemanntools";
         ExecStart = "${healthLauncher}/bin/riemann-health";
