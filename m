From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.26_=E2=86=92_3.28?=
Date: Sat, 17 Mar 2018 01:59:28 +0000
Message-ID: <36893.c373886207@nixpkgs.nixlore.dev>
In-Reply-To: <36893@nixpkgs.nixlore.dev>
References: <36893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36893#issuecomment-373886207
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, everything builds fine locally, except for the NixOS VM  but that was fixed by rebasing onto https://github.com/NixOS/nixpkgs/commit/cb88f21b16f8ecc690e1d2539fc6f55bf9987c6c After the rebase, I can start the VM, but cannot SSH into it due to https://github.com/NixOS/nixpkgs/commit/b7a2333ebe7a0916c9791f3b7a839e8095c39f7f, but tests start.

Unfortunately, GNOME does not run; apparently, due to incorrect library path being placed into the GIR/typelib files. I will need to debug the GNOME Music issue after all :weary: 

```
machine# [   37.453741] .gnome-shell-wr[1033]: Failed to load shared library '/nix/store/iazksl7q0xhrdjbib63ym0rca3dnv1s3-libgweather-3.28.0/lib/libgweather-3.28.0/build/libgweather/libgweather-3.so.15' referenced by the typelib: /nix/store/iazksl7q0xhrdjbib63ym0rca3dnv1s3-libgweather-3.28.0/lib/libgweather-3.28.0/build/libgweather/libgweather-3.so.15: cannot open shared object file: No such file or directory
```

`$(nix-build -A gnome3.gnome-shell)/share/gnome-shell/Shell-0.1.gir` contains the correct path, while `$(nix-build -A gnome3.libgweather.dev)/share/gir-1.0/GWeather-3.0.gir` or `$(nix-build -A gnome3.gnome-music)/share/org.gnome.Music/gir-1.0/Gd-1.0.gir` do not. We should look into the differences between the projects’ meson.build files. (I will try to do it tomorrow.)
