From: "abanksss" <25509383+abanksss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/freshrss: default baseUrl to virtualHost
Date: Tue, 01 Dec 2026 06:25:55 +0000
Message-ID: <595963.patch.1c539f0428f0@nixpkgs.nixlore.dev>
In-Reply-To: <595963@nixpkgs.nixlore.dev>
References: <595963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595963/commits/1c539f0428f00fe573e031f4e92aa78337a052a6
X-GitHub-Login: abanksss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201062555.yfxNPFxxLKtiFB-DX0snoEeSffjZHgcjNylMyViNeh0@z>

---
 nixos/modules/services/web-apps/freshrss.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
index 707525ae8301..bb6d78acfcbb 100644
--- a/nixos/modules/services/web-apps/freshrss.nix
+++ b/nixos/modules/services/web-apps/freshrss.nix
@@ -95,6 +95,8 @@ in
 
     baseUrl = mkOption {
       type = types.str;
+      default = "https://${cfg.virtualHost}";
+      defaultText = lib.literalExpression ''"https://''${config.services.freshrss.virtualHost}"'';
       description = "Default URL for FreshRSS.";
       example = "https://freshrss.example.com";
     };
