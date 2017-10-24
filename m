From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: torcs,nvidia -- libGL error: unable to load driver: swrast_dri.so
Date: Tue, 24 Oct 2017 06:52:35 +0000
Message-ID: <30749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30749
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
my `torcs` building issue (#30680) was fixed (#30696) but when I try running `torcs` I get following error:

    libGL error: unable to load driver: swrast_dri.so
    libGL error: failed to load driver: swrast

running with `LIBGL_DEBUG=verbose` gives

    [nix-shell:~]$ LIBGL_DEBUG=verbose torcs
    libGL: screen 0 does not appear to be DRI2 capable
    libGL: OpenDriver: trying /run/opengl-driver/lib/dri/tls/swrast_dri.so
    libGL: OpenDriver: trying /run/opengl-driver/lib/dri/swrast_dri.so
    libGL: dlopen /run/opengl-driver/lib/dri/swrast_dri.so failed (/run/opengl-driver/lib/dri/swrast_dri.so: cannot open shared object file: No such file or directory)
    libGL error: unable to load driver: swrast_dri.so
    libGL error: failed to load driver: swrast
    Visual Properties Report
    ------------------------
    Compatibility mode, properties unknown.
    freeglut (/nix/store/rrbq4m95d0rmf07p2hnh8709i65jcrpb-torcs-1.3.7/lib/torcs/torcs-bin):  ERROR:  Internal error <FBConfig with necessary capabilities not found> in function fgOpenWindow

I use following settings in my `configuration.nix`:

    hardware.opengl = {
      driSupport = true;
      driSupport32Bit = true;
    };

    services.xserver.videoDrivers = [ "nvidia" ];

I have no problem running `glxinfo` and `glxgears`.

### Steps to reproduce

    $ nix-shell -I nixpkgs=/nix/nixpkgs -p torcs

    [nix-shell:~]$ LIBGL_DEBUG=verbose torcs

## Technical details

 * System: NixOS: 18.03.git.00e56fb (Impala)
 * Nix version: nix-env (Nix) 1.11.15
 * Nixpkgs version: "18.03pre117327.3fe7cddc30"
 * Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30749
