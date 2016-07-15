From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tests fail due to failure to download curl source
Date: Fri, 15 Jul 2016 16:16:36 +0000
Message-ID: <16983.c232997554@nixpkgs.nixlore.dev>
In-Reply-To: <16983@nixpkgs.nixlore.dev>
References: <16983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16983#issuecomment-232997554
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The quick fix would be:

```
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 4a30cc1..6cd5592 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -206,6 +206,7 @@ let
                 pkgs.docbook5
                 pkgs.docbook5_xsl
                 pkgs.unionfs-fuse
+                pkgs.lndir
                 pkgs.ntp
                 pkgs.nixos-artwork
                 pkgs.perlPackages.XMLLibXML
```

But it might also be possible to change the code to use `buildEnv` instead of `symlinkJoin`.
