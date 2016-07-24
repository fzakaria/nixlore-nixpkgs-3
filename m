From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tests fail due to failure to download curl source
Date: Sun, 24 Jul 2016 15:15:05 +0000
Message-ID: <16983.c234782651@nixpkgs.nixlore.dev>
In-Reply-To: <16983@nixpkgs.nixlore.dev>
References: <16983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16983#issuecomment-234782651
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This "fixes" it:

``` diff
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index e71168a..71fea1f 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -35,6 +35,7 @@ let
         ''}

         hardware.enableAllFirmware = lib.mkForce false;
+        services.nixosManual.enable = false;

         ${replaceChars ["\n"] ["\n  "] extraConfig}
       }
```
