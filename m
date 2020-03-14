From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eog: fix broken shared-library path in typelib
Date: Sat, 14 Mar 2020 02:53:15 +0000
Message-ID: <82525.c599001611@nixpkgs.nixlore.dev>
In-Reply-To: <82525@nixpkgs.nixlore.dev>
References: <82525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82525#issuecomment-599001611
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By dumping `fallback_libpath` variable in our [Meson patch](https://github.com/NixOS/nixpkgs/blob/991bbef68351b4aa228f5f763c8d2ded2aeeb84e/pkgs/development/tools/build-managers/meson/gir-fallback-path.patch#L10), I discovered that it is not absolute so it is not passed to the scanner: `lib/eog` compared to `/nix/store/dfj5ia60hn8xj1b4lgnrxvq20hwr9jz4-gnome-documents-3.34.0/lib/gnome-documents`.

Since `get_option('libdir')` is under `get_option('prefix')`, Meson just converts it to relative path, causing our issue. We do not change this behaviour in order to not increase our divergence from upstream behaviour even further.

eog uses the value of `libdir` option [directly](https://gitlab.gnome.org/GNOME/eog/-/blob/2c4e4264091f61ce796c9ea4f983b2e70f0e8fa7/meson.build#L21) while gnome-documents [absolutize](https://gitlab.gnome.org/GNOME/gnome-documents/-/blob/4a56bc1c353c21606cc7a0caf0f939d3858ff812/meson.build#L24) it first.

Not sure if we can convince eog upstream to do it this way as well, when this is only an issue with our Meson fork.
