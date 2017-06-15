From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 58.0.3029.110 -> 59.0.3071.86
Date: Thu, 15 Jun 2017 21:22:23 +0000
Message-ID: <26512.c308869448@nixpkgs.nixlore.dev>
In-Reply-To: <26512@nixpkgs.nixlore.dev>
References: <26512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26512#issuecomment-308869448
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the relevant bits from `strace`:
```
[pid 16960] open("/run/current-system/sw/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
[pid 16960] open("/nix/var/nix/profiles/default/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
[pid 16960] open("/home/cstrahan/.nix-profile/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
[pid 16960] open("/etc/per-user-pkgs/cstrahan/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
[pid 16960] open("/run/opengl-driver-32/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
[pid 16960] open("/run/opengl-driver/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
[pid 16960] futex(0x7f03a6a64e08, FUTEX_WAKE_PRIVATE, 2147483647) = 0
[pid 16960] getpeername(2, 0x7ffe58beb9e0, [128]) = -1 ENOTSOCK (Socket operation on non-socket)
[pid 16960] futex(0x7f03a6a64e08, FUTEX_WAKE_PRIVATE, 2147483647) = 0
[pid 16960] ioctl(2, TCGETS, 0x7ffe58beb9d0) = -1 ENOTTY (Inappropriate ioctl for device)
[pid 16960] getpid()                    = 16960
[pid 16960] write(2, "\n(google-chrome:16960): GLib-GIO"..., 92 <unfinished ...>
[pid 16966] <... read resumed> "\n(google-chrome:16960): GLib-GIO"..., 131072) = 92
[pid 16966] write(1, "\n(google-chrome:16960): GLib-GIO"..., 92
```
I think we might need to do something like what was done to resolve issue https://github.com/NixOS/nixpkgs/issues/16521 in commit https://github.com/NixOS/nixpkgs/commit/5228bc9f2e2a7e85a1ec433e6a0ea4eda40bd5e4.
