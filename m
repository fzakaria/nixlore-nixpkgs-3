From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libaom: 1.0.0-errata1 -> 2.0.0
Date: Wed, 20 May 2020 15:16:40 +0000
Message-ID: <88439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88439
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Testing

Tested using `ffmpeg-full` as well as `aomenc` and `aomdec` directly, LGTM.

###### Motivation for this change

There's finally a new release :)

> 2020-05-07 v2.0.0 "Applejack"
>   First official release of libaom.
>   This release includes new real-time mode and SVC support.
>
>   - Upgrading:
>     AOM_SET_POSTPROC, AOM_CODEC_CAP_POSTPROC and AOM_CODEC_USE_POSTPROC are
>     removed.
>
>     AOM_SET_DBG_* is removed.
>
>     Multi-resolution encoding is removed.
>
>     put_frame and put_slice callbacks are removed.
>
>   - Enhancements:
>     Full-sweep document update for codec controls.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88439
base-commit: 8a77c900ddf7477e5e2ffbdb41008f37f4ef0188
