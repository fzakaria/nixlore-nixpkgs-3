From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues with GNOME 3 and Nvidia EGLStream
Date: Tue, 24 Aug 2021 14:03:55 +0000
Message-ID: <75131.c904671763@nixpkgs.nixlore.dev>
In-Reply-To: <75131@nixpkgs.nixlore.dev>
References: <75131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75131#issuecomment-904671763
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this issue because I had the same problem as @felschr.

After reading @babariviere's [comment](https://github.com/NixOS/nixpkgs/issues/75131#issuecomment-614621092), I tried to create a different `/etc/egl/egl_external_platform.d/nvidia_wayland.json` file (listed in the end). And that solved my problem. With this file, I can open steam. However, alacritty still has an error. Maybe that relates to another [issue](https://github.com/nvidia/egl-wayland/issues/34).
```
Created log file at "/tmp/Alacritty-4532.log"
[2021-08-24 20:20:17.028947543] [ERROR] [alacritty] Alacritty encountered an unrecoverable error:
                                                    
                                                    	Error creating GL context; eglCreateWindowSurface failed
```

The cause of this problem is that even though both `egl-wayland` and `nvidia-x11` packages provide `libnvidia-egl-wayland.so`, `libnvidia-egl-wayland.so` cannot be found without a json file. The [nvidia egl-wayland repo](https://github.com/NVIDIA/egl-wayland/#building-and-installing-the-library) says:
```
Notes:

The NVIDIA EGL driver uses a JSON-based loader to load all EGL External platforms available on the system.

If this library is not installed as part of a NVIDIA driver installation, a JSON configuration file must be manually added in order to make the library work with the NVIDIA driver.

The default EGL External platform JSON configuration directory is:

/usr/share/egl/egl_external_platform.d/
```

So, maybe we should add a json file `/usr/share/egl/egl_external_platform.d
/xxx.json` to the package of `nvidia-x11` and `egl-wayland`. I have tried to use a json file to load `libnvidia-egl-wayland.so` from each of them, and both of them work. The only difference I find is that using `libnvidia-egl-wayland.so` from `egl-wayland` helps gnome setting recognizes my nvidia card, while using `nvidia-x11`, gnome setting says my video card is "Unknown".

In the end, I will post my related config:
```
services.xserver = {
  enable = true;
  videoDrivers = [ "nvidia" ];
  displayManager.gdm = {
    enable = true;
    nvidiaWayland = true;
  };
  desktopManager.gnome.enable = true;
};
programs.xwayland.enable = true;
hardware.nvidia.modesetting.enable = true;
```
/etc/egl/egl_external_platform.d/nvidia_wayland.json
```
{
    "file_format_version" : "1.0.0",
    "ICD" : {
        "library_path" : "/run/opengl-driver/lib/libnvidia-egl-wayland.so"
    }
}
```
