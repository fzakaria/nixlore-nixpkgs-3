From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: UIM doesn't build on nixos-unstable
Date: Wed, 16 May 2018 17:30:25 +0000
Message-ID: <40600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40600
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Building UIM fails with a segfault in the `uim-module-manager` command on the latest unstable channel.

```
Making all in scm
make[1]: Entering directory '/tmp/nix-build-uim-1.8.6.drv-0/uim-1.8.6/scm'
make  -C ../uim uim-module-manager && \
LIBUIM_SYSTEM_SCM_FILES=/tmp/nix-build-uim-1.8.6.drv-0/uim-1.8.6/sigscheme/lib LIBUIM_SCM_FILES=/tmp/nix-build-uim-1.8.6.drv-0/uim-1.8.6/scm LIBUIM_PLUGIN_LIB_DIR=/tmp/nix-build-uim-1.8.6.drv-0/uim-1.8.6/uim/.libs UIM_DISABLE_NOTIFY=1 ../uim/uim-module-manager \
    --path ../scm --register "anthy" "anthy-utf8"      "skk" "tutcode" "byeoru" "latin" "elatin" "m17nlib" "xmload" "pyload" "viqr" "ipa-x-sampa" "look"  "ajax-ime" "social-ime" "google-cgiapi-jp" "baidu-olime-jp" "yahoo-jp"
make[2]: Entering directory '/tmp/nix-build-uim-1.8.6.drv-0/uim-1.8.6/uim'
make[2]: 'uim-module-manager' is up to date.
make[2]: Leaving directory '/tmp/nix-build-uim-1.8.6.drv-0/uim-1.8.6/uim'
make[1]: *** [Makefile:776: installed-modules.scm] Segmentation fault
make[1]: Leaving directory '/tmp/nix-build-uim-1.8.6.drv-0/uim-1.8.6/scm'
make: *** [Makefile:568: all-recursive] Error 1
builder for '/nix/store/l6c1kw0h8lnnvgk3wbb5vy7h70j0f5rh-uim-1.8.6.drv' failed with exit code 2
cannot build derivation '/nix/store/3mfqilmrarcrfpdf8np9ir869i08jqkm-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/05xc1a72qzmqnz3zhgscpf3z55mq7hls-xsession.drv': 1 dependencies couldn't be built
```

### Steps to reproduce
In `configuration.nix`, set
```
  i18n = {
    inputMethod.enabled = "uim";
    inputMethod.uim.toolbar = "gtk3-systray";
  };
```
and run `nixos-rebuild`.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.98, NixOS, 18.09pre139651.6db7f92cc2a (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos-18.09pre139651.6db7f92cc2a"`
 - channels(twey): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40600
