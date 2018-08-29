From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: do not wrap efi capsule
Date: Wed, 29 Aug 2018 09:40:41 +0000
Message-ID: <45719.c416891682@nixpkgs.nixlore.dev>
In-Reply-To: <45719@nixpkgs.nixlore.dev>
References: <45719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45719#issuecomment-416891682
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

too late, but a simpler alternative would have to remove the executable bit from the capsule before the fixup phase:
```diff
diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
index f018b5c2a7d..d2610dfc8fd 100644
--- a/pkgs/os-specific/linux/firmware/fwupd/default.nix
+++ b/pkgs/os-specific/linux/firmware/fwupd/default.nix
@@ -52,6 +52,8 @@ in stdenv.mkDerivation {
   # doCheck = true;
 
   preFixup = ''
+    chmod -x $out/libexec/fwupd/efi/fwupdx64.efi
     gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "${shared-mime-info}/share")
   '';
 
```
If this bit is really necessary, then it can be readded in postfixup.
