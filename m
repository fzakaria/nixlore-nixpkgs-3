From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using clang is impure
Date: Wed, 19 Feb 2020 02:42:22 +0000
Message-ID: <24697.c588006342@nixpkgs.nixlore.dev>
In-Reply-To: <24697@nixpkgs.nixlore.dev>
References: <24697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24697#issuecomment-588006342
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just run into this again:

Using `clang` together with `meson` in `nix-shell` on Ubuntu with an opencv dependency made meson determine that it should pass files like `/usr/lib/x86_64-linux-gnu/libopencv_highgui.so` to the linker invocation.

This happens even when I set

```meson
add_global_arguments(['--sysroot=/fix-clang-impurity'], language: 'c')
add_global_arguments(['--sysroot=/fix-clang-impurity'], language: 'cpp')
```

in meson.

**Edit:** Looks like I've re-discovered https://github.com/NixOS/nixpkgs/pull/53668#issuecomment-458138333.
