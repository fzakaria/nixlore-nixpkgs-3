From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claurst: init at 0.1.7
Date: Thu, 17 Dec 2026 17:52:56 +0000
Message-ID: <557454.c7815320497@nixpkgs.nixlore.dev>
In-Reply-To: <557454@nixpkgs.nixlore.dev>
References: <557454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557454#issuecomment-7815320497
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 557454`
Commit: `ef9c3e76bfa294023cf7e535f10207f264a3ed38`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- claurst

---

claurst
<pre>  &gt; PKG_CONFIG_PATH=/nix/store/vax1ar5fmfs73l9lzjhb6bag55s7h86c-alsa-lib-1.2.16.1-dev/lib/pkgconfig:/nix/store/qv8b7y1bpk5rn27aj6vyssj6smbl04xg-dbus-1.16.4-dev/lib/pkgconfig:/nix/store/hazspm9p76963vw707q5wcfdzw6lnn49-libxcb-1.17.0-dev/lib/pkgconfig:/nix/store/ajb5jc7xrvmcdrb8md9363m6dxxw86pc-libxkbcommon-1.13.2-dev/lib/pkgconfig PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --static --libs --cflags libzstd

  pkg-config output:
    Package libzstd was not found in the pkg-config search path.
    Perhaps you should add the directory containing `libzstd.pc&#x27;
    to the PKG_CONFIG_PATH environment variable
    No package &#x27;libzstd&#x27; found

  The system library `libzstd` required by crate `zstd-sys` was not found.
  The file `libzstd.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH contains the following:
      - /nix/store/vax1ar5fmfs73l9lzjhb6bag55s7h86c-alsa-lib-1.2.16.1-dev/lib/pkgconfig
      - /nix/store/qv8b7y1bpk5rn27aj6vyssj6smbl04xg-dbus-1.16.4-dev/lib/pkgconfig
      - /nix/store/hazspm9p76963vw707q5wcfdzw6lnn49-libxcb-1.17.0-dev/lib/pkgconfig
      - /nix/store/ajb5jc7xrvmcdrb8md9363m6dxxw86pc-libxkbcommon-1.13.2-dev/lib/pkgconfig

  HINT: you may need to install a package such as libzstd, libzstd-dev or libzstd-devel.

  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
