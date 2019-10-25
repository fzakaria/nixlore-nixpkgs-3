From: "Masayuki Takeda" <mtakeda.enigsol@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/lxd: enable some settings by default
Date: Fri, 25 Oct 2019 10:19:31 +0000
Message-ID: <71978.patch.abf5178df83b@nixpkgs.nixlore.dev>
In-Reply-To: <71978@nixpkgs.nixlore.dev>
References: <71978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71978/commits/abf5178df83b51760773b72b39bb4df29285fdca
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/lxd.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/lxd.nix b/nixos/modules/virtualisation/lxd.nix
index e92daddcce66..fdc173c854d3 100644
--- a/nixos/modules/virtualisation/lxd.nix
+++ b/nixos/modules/virtualisation/lxd.nix
@@ -81,8 +81,10 @@ in
         ExecStart = "@${pkgs.lxd.bin}/bin/lxd lxd --group lxd";
         Type = "simple";
         KillMode = "process"; # when stopping, leave the containers alone
-        LimitMEMLOCK = mkIf cfg.productionSetup "infinity";
-        LimitNOFILE = mkIf cfg.productionSetup "1048576";
+        LimitMEMLOCK = "infinity";
+        LimitNOFILE = "1048576";
+        LimitNPROC = "infinity";
+        TasksMax = "infinity";
       };
     };
 
