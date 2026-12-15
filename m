From: "juliadin" <juliadin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: swayfx-unrapped
Date: Tue, 15 Dec 2026 12:37:57 +0000
Message-ID: <602751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602751
X-GitHub-Login: juliadin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

* use nixpkgs unstable
* build swayfx package

Alternatively look at 
* https://hydra.nixos.org/build/357549701
* https://hydra.nixos.org/build/357549702

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/357549701

### Relevant log output

```console
FAILED: [code=1] sway/sway.p/ipc-json.c.o 
gcc -Isway/sway.p -Isway -I../sway -Iinclude -I../include -Iprotocols -I/nix/store/r8bn0q4xpk7p8rdf6iy5q0pn73gmgq2h-cairo-1.18.6-dev/include/cairo -I/nix/store/qcq1888m8430f1d3jl6wr2lc0jjjgl2w-freetype-2.14.3-dev/include/freetype2 -I/nix/store/qcq1888m8430f1d3jl6wr2lc0jjjgl2w-freetype-2.14.3-dev/include -I/nix/store/0vfg52w30p80b08x3afyaq5kg0cpf6fv-libdrm-2.4.134-dev/include -I/nix/store/0vfg52w30p80b08x3afyaq5kg0cpf6fv-libdrm-2.4.134-dev/include/libdrm -I/nix/store/04mzqrcdqbx34zzyljzfgv1liijhsyhx-json-c-0.19-dev/include -I/nix/store/04mzqrcdqbx34zzyljzfgv1liijhsyhx-json-c-0.19-dev/include/json-c -I/nix/store/qcn7pg6ly8wrab75dfc5v3a6c7kvspv0-libevdev-1.14.0/include/libevdev-1.0/ -I/nix/store/vz8qgqc5r7af0lnyacclwvdjs997rnz2-libinput-1.32.0-dev/include -I/nix/store/l63jn957rry8sk3gzkv218pl06z8aij8-systemd-minimal-libs-262.2-dev/include -I/nix/store/y678f1qaps9mqad4lyasl3hjd10y9kx3-glib-2.90.1-dev/include -I/nix/store/y678f1qaps9mqad4lyasl3hjd10y9kx3-glib-2.90.1-dev/include/glib-2.0 -I/nix/store/x440g0f8rky5wg0aai6akpd7ij832rxm-glib-2.90.1/lib/glib-2.0/include -I/nix/store/qkqbsxpcc0yaigw5zpqmix5m3n8z4h3c-pango-1.58.2-dev/include/pango-1.0 -I/nix/store/l8ixql7nafdhp1g3n8iiipzpfzl0xy3p-harfbuzz-14.5.1-dev/include/harfbuzz -I/nix/store/h01wcbhpcmwyfdfm1w7fwbdj5isxy6ns-pcre2-10.49-dev/include -I/nix/store/kgpqkmvlag4fc5x5s6rpl0wfskvnvfz7-pixman-0.46.4/include/pixman-1 -I/nix/store/k69xk9bslc2hp44ypl8h3yplnzr86z3c-scenefx-0.5/include/scenefx-0.5 -I/nix/store/qs9higpnb3vz6k3f8s53qim3x0j9y9ga-wayland-1.26.0-dev/include -I/nix/store/4sbarx3i32j4sw2hjnrdll77ycdq76a3-wlroots-0.20.2/include/wlroots-0.20 -I/nix/store/7fvg473ybyc1s6zyjx0z03jddzglrbwv-libxkbcommon-1.13.2-dev/include -I/nix/store/fqvmhn5mi7lf8r8ackd17iaapi7xdqd1-libxcb-1.17.0-dev/include -I/nix/store/4qlkawfh0104xlah2s62wk7crdb6afip-libxcb-wm-0.4.2-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -Werror -std=c11 -DWLR_USE_UNSTABLE -D_POSIX_C_SOURCE=200809L -Wno-unused-parameter -Wno-unused-result -Wno-missing-braces -Wno-format-zero-length -Wundef -Wvla '-DSYSCONFDIR="/etc"' '-DNIX_SYSCONFDIR="//nix/store/g97c7av04zfarm25sbssdwyl4nbdfdjm-swayfx-unwrapped-0.6.1/etc"' '-DSWAY_VERSION="0.6.1"' '-DSWAY_ORIGINAL_VERSION="1.12.0"' '-DSCENEFX_VERSION="0.5.0"' -fmacro-prefix-map=../= -pthread -MD -MQ sway/sway.p/ipc-json.c.o -MF sway/sway.p/ipc-json.c.o.d -o sway/sway.p/ipc-json.c.o -c ../sway/ipc-json.c
../sway/ipc-json.c: In function 'describe_libinput_device':
../sway/ipc-json.c:1145:17: error: enumeration value 'LIBINPUT_CONFIG_SCROLL_CIRCULAR' not handled in switch [-Werror=switch]
 1145 |                 switch (libinput_device_config_scroll_get_method(device)) {
      |                 ^~~~~~
cc1: all warnings being treated as errors
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.8, NixOS, 27.05 (Axolotl), 27.05.20261209.96fe629`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/julia/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/julia/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/julia/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/julia/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/julia/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/v3ysdlrmyhfzn09km4j2fqk15mvz1dcz-lix-2.95.4/share`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/cx7gkzsrbc34g4grgjkhvnm5bs8d2s4l-source`


### Notify maintainers

@RicArch97

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/602751
