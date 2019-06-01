From: "mardambey" <mardambey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromiumDev: doesn't build
Date: Sat, 01 Jun 2019 18:00:14 +0000
Message-ID: <62347.c497965396@nixpkgs.nixlore.dev>
In-Reply-To: <62347@nixpkgs.nixlore.dev>
References: <62347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62347#issuecomment-497965396
X-GitHub-Login: mardambey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue on `chromiumBeta`

```ERROR at //build/timestamp.gni:31:19: Script returned non-zero exit code.
build_timestamp = exec_script(compute_build_timestamp,
                  ^----------
Current dir: /tmp/nix-build-chromium-unwrapped-75.0.3770.27.drv-0/chromium-75.0.3770.27/out/Release/
Command: python /tmp/nix-build-chromium-unwrapped-75.0.3770.27.drv-0/chromium-75.0.3770.27/build/compute_build_timestamp.py default
Returned 1.
stderr:

  File "/tmp/nix-build-chromium-unwrapped-75.0.3770.27.drv-0/chromium-75.0.3770.27/build/compute_build_timestamp.py", line 102
    print SOURCE_DATE_EPOCH
                          ^
SyntaxError: invalid syntax

See //base/BUILD.gn:32:1: whence it was imported.
import("//build/timestamp.gni")
^-----------------------------
See //BUILD.gn:67:5: which caused the file to be included.
    "//base:base_perftests",
    ^----------------------
warning: The GN arg 'remove_webcore_debug_symbols' is deprecated and
warning: will be removed April 15, 2019. Please change your args.gn
warning: to use 'blink_symbol_level = 0'. https://crbug.com/943869
builder for '/nix/store/9xswrcvfignjsz3x0ydhqb1zxdav4lgf-chromium-unwrapped-75.0.3770.27.drv' failed with exit code 1
cannot build derivation '/nix/store/5h5sxx5pacdlx3pgh4dfxqcsfgy2mv6b-chromium-beta-75.0.3770.27.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ymyxj2jvgiamz5g6643hnki8mjaw0kb8-system-path.drv': 1 dependencies couldn't be built```

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.43, NixOS, 18.09.git.696c6be (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos-19.09pre181346.b3dd39ca0e9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
