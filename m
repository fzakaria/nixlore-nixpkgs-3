From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/paperless: restrict Gotenberg and Tika network access
Date: Mon, 21 Dec 2026 01:10:01 +0000
Message-ID: <605296.patch.4d7cc45688b1@nixpkgs.nixlore.dev>
In-Reply-To: <605296@nixpkgs.nixlore.dev>
References: <605296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605296/commits/4d7cc45688b1ab619b9be921d2dd1f5a5aa99d2c
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/paperless.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index 8ff9cafcbeb4..264f2b1ac4e0 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -773,11 +773,15 @@ in
           # https://github.com/paperless-ngx/paperless-ngx/blob/v3.3.1/docker/compose/docker-compose.sqlite-tika.yml#L64-L66
           chromium.disableJavascript = true;
           extraArgs = [ "--chromium-allow-list=^file:///tmp/.*" ];
+          # https://github.com/paperless-ngx/paperless-ngx/commit/6e7154ef648359bc8d042dc5d2f4be31654f2b90
+          restrictNetwork = true;
         };
 
         services.tika = lib.mkIf cfg.configureTika {
           enable = true;
           enableOcr = true;
+          # https://github.com/paperless-ngx/paperless-ngx/commit/6e7154ef648359bc8d042dc5d2f4be31654f2b90
+          restrictNetwork = true;
         };
       }
 
