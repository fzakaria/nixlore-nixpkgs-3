From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add Jellyfin module
Date: Sun, 14 Apr 2019 11:31:26 +0000
Message-ID: <59465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59465
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Emby is now proprietary (see #51832), [Jellyfin](https://github.com/jellyfin/jellyfin) is an active fork and already in nixpkgs unstable since PR #57046.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

As for the implementation, this is a simplified copy of the Emby module:

- The pre-start script was removed in favor of specifying `StateDirectory` (at the cost of removing the `dataDir` option)
- Also specify the cache directory
- Add Jellyfin UID and GID

Notes:

I would have liked to use `DynamicUser` to avoid adding another UID and GID (we are dangerously approaching 399!), but since in a typical media server usecase, Jellyfin will have to access external directories, probably from another user, a static user and group is the simplest solution.

Another solution would have been to use `DynamicUser`, and add an option to specify extra static groups to add to the Jellyfin service (`SupplementaryGroups`), and let the user manage their media libraries accordingly.

One more minor detail is that I think the `ffmpeg` and `ffprobe` options now take two dashes instead of one and it isn't currently reflected in the `jellyfin` package. I don't mind changing that in this PR but it seemed somewhat out of place ^^

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59465
base-commit: a210440959209b14c8bc0ca965a03377ee7e8934
