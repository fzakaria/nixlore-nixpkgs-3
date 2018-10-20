From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_meson:_0.46.1_=E2=86=92_0.48.2?=
Date: Sat, 20 Oct 2018 21:10:19 +0000
Message-ID: <46020.c431618302@nixpkgs.nixlore.dev>
In-Reply-To: <46020@nixpkgs.nixlore.dev>
References: <46020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46020#issuecomment-431618302
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started consistently getting the error:

```
output '/nix/store/79kvzi8yjlryyawk8pv6snw3frndf5p2-extra-utils' is not allowed to refer to the following paths:
       /nix/store/3v5r7fkrbkw2qajadvjbf6p6qriz9p1i-gcc-7.3.0-lib
error: build of '/nix/store/yfm71c4m2b52cckw7b52g05jcp8dxdg2-extra-utils.drv' failed
```

Adding `-Dlink-udev-shared=false` to `systemd`’s `mesonFlags` does not fix this.
