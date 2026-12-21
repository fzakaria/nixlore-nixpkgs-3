From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/paperless: restrict Gotenberg and Tika network access
Date: Mon, 21 Dec 2026 01:10:01 +0000
Message-ID: <605296.patch.5dc801f3f472@nixpkgs.nixlore.dev>
In-Reply-To: <605296@nixpkgs.nixlore.dev>
References: <605296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605296/commits/5dc801f3f4726f173e4c802a48f8782a7a597b1b
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/paperless.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index 8ff9cafcbeb4..a00ac648921b 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -456,6 +456,9 @@ in
       default = false;
       description = ''
         Whether to configure Tika and Gotenberg to process Office and e-mail files with OCR.
+
+        This also limits these services to loopback network access only, see
+        {option}`services.gotenberg.restrictNetwork` and {option}`services.tika.restrictNetwork`.
       '';
     };
 
@@ -773,11 +776,13 @@ in
           # https://github.com/paperless-ngx/paperless-ngx/blob/v3.3.1/docker/compose/docker-compose.sqlite-tika.yml#L64-L66
           chromium.disableJavascript = true;
           extraArgs = [ "--chromium-allow-list=^file:///tmp/.*" ];
+          restrictNetwork = lib.mkDefault true;
         };
 
         services.tika = lib.mkIf cfg.configureTika {
           enable = true;
           enableOcr = true;
+          restrictNetwork = lib.mkDefault true;
         };
       }
 
