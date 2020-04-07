From: "hax404" <hax404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] sky: 2.1.7369 -> 2.1.7520
Date: Tue, 07 Apr 2020 14:51:42 +0000
Message-ID: <84613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84613
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
another approach of https://github.com/NixOS/nixpkgs/pull/80022

it builds, but i get
```
sky: /nix/store/c9fjz7f99bcspnsiw3jlvnr66w2jfczn-sky-2.1.7520.1/lib/libavformat-ffmpeg.so.56: version `LIBAVFORMAT_FFMPEG_56' not found (required by /nix/store/c9fjz7f99bcspnsiw3jlvnr66w2jfczn-sky-2.1.7520.1/lib/libsipw.so.1)
sky: /nix/store/c9fjz7f99bcspnsiw3jlvnr66w2jfczn-sky-2.1.7520.1/lib/libavcodec-ffmpeg.so.56: version `LIBAVCODEC_FFMPEG_56' not found (required by /nix/store/c9fjz7f99bcspnsiw3jlvnr66w2jfczn-sky-2.1.7520.1/lib/libsipw.so.1)
sky: /nix/store/c9fjz7f99bcspnsiw3jlvnr66w2jfczn-sky-2.1.7520.1/lib/libswscale-ffmpeg.so.3: version `LIBSWSCALE_FFMPEG_3' not found (required by /nix/store/c9fjz7f99bcspnsiw3jlvnr66w2jfczn-sky-2.1.7520.1/lib/libsipw.so.1)
sky: /nix/store/8zxiz4i59h1c7qfk5zg23x1bfzzyykiq-curl-7.68.0/lib/libcurl.so.4: no version information available (required by /nix/store/c9fjz7f99bcspnsiw3jlvnr66w2jfczn-sky-2.1.7520.1/lib/libsipw.so.1)
sky: /nix/store/9qk1xv6l74cvrkfv70zam3s30b6v6nmr-openssl-1.0.2u/lib/libssl.so.1.0.0: no version information available (required by /nix/store/c9fjz7f99bcspnsiw3jlvnr66w2jfczn-sky-2.1.7520.1/lib/libsipw.so.1)
sky: /nix/store/9qk1xv6l74cvrkfv70zam3s30b6v6nmr-openssl-1.0.2u/lib/libcrypto.so.1.0.0: no version information available (required by /nix/store/c9fjz7f99bcspnsiw3jlvnr66w2jfczn-sky-2.1.7520.1/lib/libsipw.so.1)
sky: /nix/store/9qk1xv6l74cvrkfv70zam3s30b6v6nmr-openssl-1.0.2u/lib/libcrypto.so.1.0.0: no version information available (required by /nix/store/c9fjz7f99bcspnsiw3jlvnr66w2jfczn-sky-2.1.7520.1/lib/libfreerdp.so.2.0)
sky: /nix/store/9qk1xv6l74cvrkfv70zam3s30b6v6nmr-openssl-1.0.2u/lib/libssl.so.1.0.0: no version information available (required by /nix/store/c9fjz7f99bcspnsiw3jlvnr66w2jfczn-sky-2.1.7520.1/lib/libfreerdp.so.2.0)
sky: /nix/store/mvw8vp580089x2zmkx4k90lyzc6wvnv6-ffmpeg-2.8.15/lib/libavutil.so.54: version `LIBAVUTIL_FFMPEG_54' not found (required by /nix/store/c9fjz7f99bcspnsiw3jlvnr66w2jfczn-sky-2.1.7520.1/lib/libfreerdp-client.so.2.0)
sky: /nix/store/c9fjz7f99bcspnsiw3jlvnr66w2jfczn-sky-2.1.7520.1/lib/libavcodec-ffmpeg.so.56: version `LIBAVCODEC_FFMPEG_56' not found (required by /nix/store/c9fjz7f99bcspnsiw3jlvnr66w2jfczn-sky-2.1.7520.1/lib/libfreerdp-client.so.2.0)
sky: /nix/store/9qk1xv6l74cvrkfv70zam3s30b6v6nmr-openssl-1.0.2u/lib/libcrypto.so.1.0.0: no version information available (required by /nix/store/c9fjz7f99bcspnsiw3jlvnr66w2jfczn-sky-2.1.7520.1/lib/libfreerdp-shadow.so.2.0)
sky: /nix/store/9qk1xv6l74cvrkfv70zam3s30b6v6nmr-openssl-1.0.2u/lib/libssl.so.1.0.0: no version information available (required by /nix/store/c9fjz7f99bcspnsiw3jlvnr66w2jfczn-sky-2.1.7520.1/lib/libwinpr.so.1.1)
sky: /nix/store/9qk1xv6l74cvrkfv70zam3s30b6v6nmr-openssl-1.0.2u/lib/libcrypto.so.1.0.0: no version information available (required by /nix/store/c9fjz7f99bcspnsiw3jlvnr66w2jfczn-sky-2.1.7520.1/lib/libwinpr.so.1.1)
```
and I have no idea, how to work around this.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84613
base-commit: d7b98129fea1ed08a645096b16c424e3cabf77e5
