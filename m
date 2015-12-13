From: "Christoph Hrdinka" <c.github@hrdinka.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nsd service: add version option
Date: Sun, 13 Dec 2015 15:24:50 +0000
Message-ID: <11679.patch.4537c9e8d6b6@nixpkgs.nixlore.dev>
In-Reply-To: <11679@nixpkgs.nixlore.dev>
References: <11679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11679/commits/4537c9e8d6b64d780fe77bcf14a3c1500872fadc
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nsd.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/networking/nsd.nix b/nixos/modules/services/networking/nsd.nix
index e85f26811257..583ccdf62700 100644
--- a/nixos/modules/services/networking/nsd.nix
+++ b/nixos/modules/services/networking/nsd.nix
@@ -55,6 +55,7 @@ let
       port:                ${toString cfg.port}
       verbosity:           ${toString cfg.verbosity}
       hide-version:        ${yesOrNo  cfg.hideVersion}
+      ${maybeString "version: " cfg.version}
       identity:            "${cfg.identity}"
       ${maybeString "nsid: " cfg.nsid}
       tcp-count:           ${toString cfg.tcpCount}
@@ -376,6 +377,16 @@ in
         '';
       };
 
+      version = mkOption {
+        type        = types.nullOr types.str;
+        default     = null;
+        description = ''
+          The version string replied for CH TXT version.server and version.bind
+          queries. Will use the compiled package version on null.
+          See hideVersion for enabling/disabling this responses.
+        '';
+      };
+
       identity = mkOption {
         type        = types.str;
         default     = "unidentified server";
