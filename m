From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/83] tree-wide: /var/run -> /run
Date: Thu, 04 Oct 2018 07:16:33 +0000
Message-ID: <47856.patch.7dcd7adcfc97@nixpkgs.nixlore.dev>
In-Reply-To: <47856@nixpkgs.nixlore.dev>
References: <47856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47856/commits/7dcd7adcfc974cffe0c3c604250c8a92cd03aee8
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/monitoring/prometheus/exporters/dovecot.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/dovecot.nix b/nixos/modules/services/monitoring/prometheus/exporters/dovecot.nix
index 4ca6d4e5f8b6..9d03ce548e58 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/dovecot.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/dovecot.nix
@@ -17,8 +17,8 @@ in
     };
     socketPath = mkOption {
       type = types.path;
-      default = "/var/run/dovecot/stats";
-      example = "/var/run/dovecot2/stats";
+      default = "/run/dovecot/stats";
+      example = "/run/dovecot2/stats";
       description = ''
         Path under which the stats socket is placed.
         The user/group under which the exporter runs,
