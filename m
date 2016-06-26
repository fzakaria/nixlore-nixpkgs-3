From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorandr: 4f5e2401ef -> 59f6aec0b
Date: Sun, 26 Jun 2016 16:08:39 +0000
Message-ID: <16439.c228608624@nixpkgs.nixlore.dev>
In-Reply-To: <16439@nixpkgs.nixlore.dev>
References: <16439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16439#issuecomment-228608624
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great! I think it might be good to also change the commit message to reflect the new version number.

While trying the script it seems to work fine but I got an error about missing xxd:

```
rycee@beta:~/devel/nixpkgs$ ./result/bin/autorandr --change --default horizontal
which: no xxd in (/home/rycee/.nix-profile/bin:/home/rycee/.nix-profile/sbin:/home/rycee/bin:/home/rycee/.local/bin:/home/rycee/bin:/var/setuid-wrappers:/home/rycee/.nix-profile/bin:/home/rycee/.nix-profile/sbin:/home/rycee/.nix-profile/lib/kde4/libexec:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/sbin:/nix/var/nix/profiles/default/lib/kde4/libexec:/run/current-system/sw/bin:/run/current-system/sw/sbin:/run/current-system/sw/lib/kde4/libexec)
No suitable profile detected, falling back to horizontal
 -> stacking all outputs horizontally at their largest modes
rycee@beta (✗ 1):~/devel/nixpkgs$ 
```

To avoid this warning I tried this:

``` patch
diff --git a/pkgs/tools/misc/autorandr/default.nix b/pkgs/tools/misc/autorandr/default.nix
index 3e922ab..552dc11 100644
--- a/pkgs/tools/misc/autorandr/default.nix
+++ b/pkgs/tools/misc/autorandr/default.nix
@@ -2,7 +2,8 @@
 , stdenv
 , enableXRandr ? true, xrandr ? null
 , enableDisper ? true, disper ? null
-, xdpyinfo }:
+, xdpyinfo
+, python }:

 assert enableXRandr -> xrandr != null;
 assert enableDisper -> disper != null;
@@ -27,7 +28,9 @@ in
       substituteInPlace "autorandr" \
         --replace "/usr/bin/xrandr" "${if enableXRandr then xrandr else "/nowhere"}/bin/xrandr" \
         --replace "/usr/bin/disper" "${if enableDisper then disper else "/nowhere"}/bin/disper" \
-        --replace "/usr/bin/xdpyinfo" "${xdpyinfo}/bin/xdpyinfo"
+        --replace "/usr/bin/xdpyinfo" "${xdpyinfo}/bin/xdpyinfo" \
+        --replace "which xxd" "false" \
+        --replace "python" "${python}/bin/python"
     '';

     installPhase = ''
```

but I don't know if it is very pretty.
