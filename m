From: "Sergey Mironov" <mironov.sergey@huawei.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xrdp: fix rsakey.ini permissions
Date: Wed, 08 May 2019 20:44:31 +0000
Message-ID: <61160.patch.e4eee48219a0@nixpkgs.nixlore.dev>
In-Reply-To: <61160@nixpkgs.nixlore.dev>
References: <61160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61160/commits/e4eee48219a08f3c62fdeb6286deeba9502ad844
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/xrdp.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
index a1c5d879f3cb..097b104bdbd6 100644
--- a/nixos/modules/services/networking/xrdp.nix
+++ b/nixos/modules/services/networking/xrdp.nix
@@ -136,6 +136,9 @@ in
             mkdir -p /var/run/xrdp
             ${cfg.package}/bin/xrdp-keygen xrdp /var/run/xrdp/rsakeys.ini
           fi
+
+          chown xrdp:xrdp /var/run/xrdp/rsakeys.ini
+          chmod 600 /var/run/xrdp/rsakeys.ini
         '';
         serviceConfig = {
           User = "xrdp";
