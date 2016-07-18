From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tests fail due to failure to download curl source
Date: Mon, 18 Jul 2016 13:42:32 +0000
Message-ID: <16983.c233331719@nixpkgs.nixlore.dev>
In-Reply-To: <16983@nixpkgs.nixlore.dev>
References: <16983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16983#issuecomment-233331719
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oddly, this does not fix it:

``` diff
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index e71168a..53ac5ac 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -215,6 +215,7 @@ let
                 # curl's tarball, we see what it's trying to download
                 pkgs.curl
               ]
+              ++ (let manual = import ../../doc; in manual.nativeBuildInputs)
               ++ optional (bootLoader == "grub" && grubVersion == 1) pkgs.grub
               ++ optionals (bootLoader == "grub" && grubVersion == 2) [ pkgs.grub2 pkgs.grub2_efi ];
```
