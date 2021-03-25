From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools doesn't enable display autoscaling on Wayland
Date: Thu, 25 Mar 2021 17:26:09 +0000
Message-ID: <45751.c807139726@nixpkgs.nixlore.dev>
In-Reply-To: <45751@nixpkgs.nixlore.dev>
References: <45751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45751#issuecomment-807139726
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gets around the display issue and somewhat fixes the mouse though it will won't move out of the guest window and is a little choppy.

```nix
# Fixup screen scaling in wayland for open-vm-tools
  nixpkgs.overlays = [
      (self: super: with super; {
        open-vm-tools = open-vm-tools.overrideAttrs (old: {
          postFixup = old.postFixup or "" + ''
            l=$out/lib/open-vm-tools/plugins/vmsvc/libresolutionKMS.so
            old_rpath="$(patchelf --print-rpath $l)"
            patchelf --set-rpath "$old_rpath:${systemd}/lib:${libdrm}/lib" $l
            l=$out/lib/open-vm-tools/plugins/vmusr/libresolutionSet.so
            old_rpath="$(patchelf --print-rpath $l)"
            patchelf --set-rpath "$old_rpath:${systemd}/lib:${libdrm}/lib" $l
            l=$out/lib/open-vm-tools/plugins/common/libvix.so
            old_rpath="$(patchelf --print-rpath $l)"
            patchelf --set-rpath "$old_rpath:${linux-pam}/lib" $l
          '';
        });
      })
    ];

    environment.etc."vmware-tools/tools.conf" = {
      mode = "0444";
      text = ''
        [resolutionKMS]
        enable=true
    ''; };

```
