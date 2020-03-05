From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] jellyfin-mpv-shim: init at 1.4.1
Date: Thu, 05 Mar 2020 11:04:20 +0000
Message-ID: <81817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81817
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Tested using Jellyfin 10.4.3 and mpv 0.32.0 under sway 1.4.

Needed to update python-mpv-jsonipc to 1.1.7 and added jellyfin-apiclient-python at 1.4.0.

When running the checks a `[Errno 13] Permission denied: '/homeless-shelter'` error occurs. I grepped in nixpkgs where other packages just set  `HOME=$TMPDIR` - is this acceptable?

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```
/nix/store/x4vkx44zvd2q3g9vlmmb8qrz831fifbd-jellyfin-mpv-shim-1.4.1	 443.1M
/nix/store/rxh4y34gh2gfc3rlb5wrirxzzkx7aa5k-python3.7-jellyfin-apiclient-python-1.4.0	  109.7M
/nix/store/5iv2ldpp410l80spdkl8zkgmbinzdkm9-python3.7-python-mpv-jsonipc-1.1.6	  109.9M
/nix/store/7g0z4prrd163p1ajmw97s2vhs34qnizd-python3.7-python-mpv-jsonipc-1.1.7	  109.9M
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81817
base-commit: 3eea746d74d1fdfa57eef62b9159f5a51f23562a
