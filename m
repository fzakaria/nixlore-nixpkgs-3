From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublimetext3 fails to run
Date: Fri, 03 May 2019 03:02:39 +0000
Message-ID: <60807.c488907132@nixpkgs.nixlore.dev>
In-Reply-To: <60807@nixpkgs.nixlore.dev>
References: <60807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60807#issuecomment-488907132
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weirdly, `strace` shows a narrower set of directories when calling `rewrite`:

```
openat(AT_FDCWD, "/run/opengl-driver/lib/libcairo.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wxn6mfw2c78fhh2jhkx3w1l0rhpy1lrg-gpaste-3.32.0/lib/libcairo.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/siks2gcfwx6qwh27m7c5r5lixcr621bd-glibc-2.27/lib/libcairo.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/siks2gcfwx6qwh27m7c5r5lixcr621bd-glibc-2.27/lib/libcairo.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver/lib/libcairo.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wxn6mfw2c78fhh2jhkx3w1l0rhpy1lrg-gpaste-3.32.0/lib/libcairo.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/siks2gcfwx6qwh27m7c5r5lixcr621bd-glibc-2.27/lib/libcairo.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/siks2gcfwx6qwh27m7c5r5lixcr621bd-glibc-2.27/lib/libcairo.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
write(2, "Unable to load cairo_clip from l"..., 43Unable to load cairo_clip from libcairo.so
```

versus

```
openat(AT_FDCWD, "/run/opengl-driver/lib/libcairo.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wxn6mfw2c78fhh2jhkx3w1l0rhpy1lrg-gpaste-3.32.0/lib/libcairo.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/dl9y5q1wvxpgd6qsb4f5vvacfw0pg3sa-libX11-1.6.7/lib/libcairo.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/yq7yg0krl4z0g1fzzk6nkb11h1awx4xx-glib-2.60.0/lib/libcairo.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/d5b6yb9jh542gb97mi47n8j68idyi93x-gtk+3-3.24.8/lib/libcairo.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/yhxzag4y9vyfgkwrjwmzsz6xy5i8hhg3-cairo-1.16.0/lib/libcairo.so", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0j\1\0\0\0\0\0"..., 832) = 832
```

It is also weird that “Unable to load libcairo.so” is not printed.
