From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syslinux broken on i686, blocking nixos-unstable
Date: Mon, 04 May 2020 22:01:58 +0000
Message-ID: <86846.c623731465@nixpkgs.nixlore.dev>
In-Reply-To: <86846@nixpkgs.nixlore.dev>
References: <86846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86846#issuecomment-623731465
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick and dirty fix would be something like:
```
diff --git a/pkgs/os-specific/linux/syslinux/default.nix b/pkgs/os-specific/linux/syslinux/default.nix
index 06b31302eb8..afcbcffad8d 100644
--- a/pkgs/os-specific/linux/syslinux/default.nix
+++ b/pkgs/os-specific/linux/syslinux/default.nix
@@ -70,6 +70,7 @@ stdenv.mkDerivation {
     "DATADIR=$(out)/share"
     "MANDIR=$(out)/share/man"
     "PERL=perl"
+    (stdenv.lib.optionals stdenv.isi686 [ "bios" "efi32" ])
   ];
 
   doCheck = false; # fails. some fail in a sandbox, others require qemu
```

I'm not sure if I can come up with anything better in any reasonable timeframe, tbh.
