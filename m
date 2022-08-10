From: "em-winterschon" <em-winterschon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: non-nixos: Could not initialize GLX, Aborted (core dumped)
Date: Wed, 10 Aug 2022 19:48:29 +0000
Message-ID: <82959.c1211193965@nixpkgs.nixlore.dev>
In-Reply-To: <82959@nixpkgs.nixlore.dev>
References: <82959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82959#issuecomment-1211193965
X-GitHub-Login: em-winterschon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gslin 
> My workaround is to use QT_XCB_GL_INTEGRATION=xcb_egl instead of QT_XCB_GL_INTEGRATION=none 

After trying that, with the following executed via CLI instead of using Gnome's app icon to start Zoom, my video (Logitech C930e) is working when testing a session via a single user video call, but this is not a long term solution that I trust when needing to be on corporate meetings where career requirements are on the line. 

`QT_XCB_GL_INTEGRATION=xcb_egl flatpak run us.zoom.Zoom`

Running with the following versions:
```
Flatpak: us.zoom.Zoom = 5.11.3.3882
RHEL 8.6 x86_64
Kernel 5.18.5-1.el8.elrepo.x86_64
Nvidia related RPMs:
dnf-plugin-nvidia-2.0-1.el8.noarch
kmod-nvidia-latest-dkms-515.65.01-1.el8.x86_64
nvidia-driver-515.65.01-1.el8.x86_64
nvidia-driver-cuda-515.65.01-1.el8.x86_64
nvidia-driver-cuda-libs-515.65.01-1.el8.x86_64
nvidia-driver-devel-515.65.01-1.el8.x86_64
nvidia-driver-libs-515.65.01-1.el8.x86_64
nvidia-driver-NvFBCOpenGL-515.65.01-1.el8.x86_64
nvidia-driver-NVML-515.65.01-1.el8.x86_64
nvidia-kmod-common-515.65.01-1.el8.noarch
nvidia-libXNVCtrl-515.65.01-1.el8.x86_64
nvidia-libXNVCtrl-devel-515.65.01-1.el8.x86_64
nvidia-modprobe-515.65.01-1.el8.x86_64
nvidia-persistenced-515.65.01-1.el8.x86_64
nvidia-settings-515.65.01-1.el8.x86_64
nvidia-xconfig-515.65.01-1.el8.x86_64
```
