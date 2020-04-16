From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues with GNOME 3 and Nvidia EGLStream
Date: Thu, 16 Apr 2020 12:27:31 +0000
Message-ID: <75131.c614621092@nixpkgs.nixlore.dev>
In-Reply-To: <75131@nixpkgs.nixlore.dev>
References: <75131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75131#issuecomment-614621092
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last few evenings, I have tinkered around a bit. I was not successful so far. Here are my findings:
* I have set the following options:
```
  hardware.nvidia.modesetting.enable = true;
  xserver.displayManager.gdm.nvidiaWayland = true;
  boot.kernelPackages = pkgs.linuxPackages_5_6; #  (5.6.3)
```
* This page says that there is no acceleration support for xwayland and nvidia yet https://wiki.gnome.org/Initiatives/Wayland/NVIDIA but glxgears fails   to start, so I think this is another issue
* There are multiple versions of `libnvidia-egl-wayland.so.1.1.4`: One from the egl-wayland package, the other from nvidia-x11 package. As the one in `/run/opengl-driver` is loaded, I tried to replace it with the one from egl-wayland. Though, the result is the same with both.
* When starting an application, which would use acceleration, I can observe this line in the kernel log:  `broken atomic modeset userspace detected, disabling atomic`
* Using `strace Xwayland :2 -rootless`, I can see that `/dev/dri/card0` is accessed, though one of the calls fails:
```
DRM_IOCTL_SET_VERSION) = EACCES (Permission denied)
```
* one more thing: looking at `nvidia-smi`, gnome-shell is listed. Maybe it has working acceleration?

Edit: Got a bit further:
Found a reference to an additional directory, which is used to look up libraries:
```
strings /run/opengl-driver/lib/libEGL_nvidia.so.440.82|grep external_pl
/etc/egl/egl_external_platform.d:/usr/share/egl/egl_external_platform.d
```
Creating a file in there:
```
nvidia_wayland.json 
{
    "file_format_version" : "1.0.0",
    "ICD" : {
        "library_path" : "/run/opengl-driver/lib/libnvidia-egl-wayland.so.1"
    }
}
```
with the file in /run/opengl-driver/lib/libnvidia-egl-wayland.so.1 being replaced by the one from egl-wayland package.

Now the error in xwayland is just a warning:
```
gnome-shell[31038]: xwayland glamor: GBM backend (default) is not available
gnome-shell[31038]: Missing Wayland requirements for glamor GBM backend
gnome-shell[31038]: glamor: Using nvidia's EGLStream interface, direct rendering impossible.
gnome-shell[31038]: glamor: Performance may be affected. Ask your vendor to support GBM!
```
I can run `kitty` a wayland native terminal, but `glxgears` still fails


If you have any suggestions, what to try next, I would be glad to give it a try.
