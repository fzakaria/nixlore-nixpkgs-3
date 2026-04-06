From: "hoptodesk" <hoptodesk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hoptodesk: init at 1.46.99
Date: Mon, 06 Apr 2026 14:56:37 +0000
Message-ID: <495142.c4192932531@nixpkgs.nixlore.dev>
In-Reply-To: <495142@nixpkgs.nixlore.dev>
References: <495142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495142#issuecomment-4192932531
X-GitHub-Login: hoptodesk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260406145637.PbojVuMdcs8ziGBE3JHlTbhgatfcuGChabO05z6Po40@z>

> For Discord, Slack and VSCode the source code is not available. That's why they're not built from source. Platform-specific native dependencies don't sound like a challenge. If you have specific questions, please, go ahead and we'll get it built.

Ok, you can try to build if you like, the source code is at: https://gitlab.com/hoptodesk/hoptodesk

Overview of the build process for Linux x86_64:

System dependencies (dev headers):
gtk3, libxcb, libxdo, libxfixes, alsa-lib, libpulseaudio, systemd, linux-pam, libva, libvdpau, gstreamer + gst-plugins-base, clang/libclang, openssl, pkg-config, nasm, yasm, cmake

vcpkg libraries (statically linked codecs):

libvpx:x64-linux
libyuv:x64-linux
opus:x64-linux
These are built via vcpkg. Set VCPKG_ROOT to point to the vcpkg installation. Alternatively, the linux-pkg-config feature flag (--features=linux-pkg-config) enables finding these via system pkg-config instead of vcpkg, which may be more natural for Nix.

Sciter UI engine:
You can get the x86_64 Linux version from the sciter-sdk releases (bin.lnx/x64/libsciter-gtk.so).  You will also need to download from the sciter repo packfolder to bundle the HTML/CSS/TIS files.

Build commands:

export VCPKG_ROOT=/path/to/vcpkg
cargo build --release --features=packui

Runtime dependencies:
gtk3, libxcb, libxdo, libxfixes, alsa-lib, libpulseaudio, systemd, linux-pam, libva, libvdpau, gst-plugins-base, curl
