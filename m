From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/prosody: use sqlite database
Date: Sat, 22 Sep 2018 20:24:47 +0000
Message-ID: <47185.patch.6e14ae175952@nixpkgs.nixlore.dev>
In-Reply-To: <47185@nixpkgs.nixlore.dev>
References: <47185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47185/commits/6e14ae175952a7d188b90d09d465759da81502c0
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test didn't catch an issue with luadbi because it used
internal storage only. Switch to sqlite to test sql access.
---
 nixos/tests/prosody.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/prosody.nix b/nixos/tests/prosody.nix
index 5d33aaf8d65d..61ae5bb38ed9 100644
--- a/nixos/tests/prosody.nix
+++ b/nixos/tests/prosody.nix
@@ -6,6 +6,9 @@ import ./make-test.nix {
       enable = true;
       # TODO: use a self-signed certificate
       c2sRequireEncryption = false;
+      extraConfig = ''
+        storage = "sql"
+      '';
     };
     environment.systemPackages = let
       sendMessage = pkgs.writeScriptBin "send-message" ''
