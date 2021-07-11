From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues with GNOME 3 and Nvidia EGLStream
Date: Sun, 11 Jul 2021 11:58:46 +0000
Message-ID: <75131.c877787010@nixpkgs.nixlore.dev>
In-Reply-To: <75131@nixpkgs.nixlore.dev>
References: <75131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75131#issuecomment-877787010
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated to the latest nixos-unstable (45fc7d4a35c5) which includes updated `xwayland` & `egl-wayland`, but I'm still facing issues.

While it's generally working I have problems with some apps.
`kitty`:
```
[192 13:26:15.149439] [glfw error 65542]: EGL: Failed to get EGL display: Success
[192 13:26:15.159831] Traceback (most recent call last):
  File "/nix/store/sdr311kij8ipyyg0was3a1mik84vmjl6-kitty-0.21.2/bin/../lib/kitty/kitty/main.py", line 344, in main
    _main()
  File "/nix/store/sdr311kij8ipyyg0was3a1mik84vmjl6-kitty-0.21.2/bin/../lib/kitty/kitty/main.py", line 337, in _main
    run_app(opts, cli_opts, bad_lines)
  File "/nix/store/sdr311kij8ipyyg0was3a1mik84vmjl6-kitty-0.21.2/bin/../lib/kitty/kitty/main.py", line 183, in __call__
    _run_app(opts, args, bad_lines)
  File "/nix/store/sdr311kij8ipyyg0was3a1mik84vmjl6-kitty-0.21.2/bin/../lib/kitty/kitty/main.py", line 156, in _run_app
    window_id = create_os_window(
ValueError: Failed to create GLFWwindow
```
`alacritty`:
```
Created log file at "/run/user/1000/Alacritty-8434.log"
[2021-07-11 13:27:51.630725226] [ERROR] [alacritty] Alacritty encountered an unrecoverable error:
                                                    
                                                        Error creating GL context; Could not create EGL display object
```
`glxinfo`:
```
name of display: :0
Error: couldn't find RGB GLX visual or fbconfi
```

Additionally in my system logs I can see:
```
Jul 11 13:16:17 felix-nixos gnome-shell[2720]: Failed to initialize glamor, falling back to sw
Jul 11 13:16:17 felix-nixos gnome-shell[2720]: Missing Wayland requirements for glamor EGLStream backend
Jul 11 13:16:17 felix-nixos gnome-shell[2720]: glamor: 'wl_eglstream_display' not supported
Jul 11 13:16:17 felix-nixos gnome-shell[2720]: Missing Wayland requirements for glamor GBM backend
```

`firefox` & `firefox-wayland` are both working.

My relevant config:
```
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia.modesetting.enable = true;
  hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.beta;

  services.xserver.enable = true;
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.displayManager.gdm.nvidiaWayland = true;
  services.xserver.displayManager.gnome.enable = true;

  programs.xwayland.enable = true;
```

I also tried using an overlay to apply the new meson flags from @baracoder's overlay:
```
  xwayland = super.xwayland.overrideAttrs (a: rec {
    mesonFlags = a.mesonFlags ++ [ "-Ddri3=true" "-Dglamor=true" ];
  });
```

Is there anything else I need to set up?
