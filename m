From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No input devices available
Date: Wed, 18 Mar 2020 11:47:09 +0000
Message-ID: <80960.c600577114@nixpkgs.nixlore.dev>
In-Reply-To: <80960@nixpkgs.nixlore.dev>
References: <80960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80960#issuecomment-600577114
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to load the udev module with `pacmd load-module module-udev-detect` results in journal entries
```
Mar 18 12:38:57 tutnix pulseaudio[1970]: E: [pulseaudio] ltdl-bind-now.c: \
Failed to open module \
/nix/store/ckijn7gwv48431rps1k555apm5gqlzv4-pulseaudio-13.0/lib/pulse-13.0/modules/module-udev-detect.so: \
/nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libc.so.6: \
version `GLIBC_2.28' not found \
(required by /nix/store/rdhh08lnd5s0r236aii0b1jrdcwgccfw-systemd-243.7-lib/lib/libudev.so.1)
Mar 18 12:38:57 tutnix pulseaudio[1970]: E: [pulseaudio] module.c: \
Failed to open module "module-udev-detect".
```
