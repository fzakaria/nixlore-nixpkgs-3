From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/etesync-dav: init module
Date: Fri, 27 Mar 2020 09:32:55 +0000
Message-ID: <83479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83479
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[etesync-dav](https://github.com/etesync/etesync-dav) was recently packaged in #76886 and since then I've been using this module locally. I think it could be useful to others.

One thing to consider is that the current implementation requires that the user go to the management panel once the service is running (default `http://localhost:37358`), use their etesync credentials to login, and then copy the generated password for use in other programs that want to use etesync-dav to bridge the connection to etesync. It might be possible to have the credentials generated on startup from some additional module options (e.g. `etesyncUsername`, `etesyncPasswordCommand`) similarly to [here](https://github.com/etesync/etesync-dav/tree/master/examples/systemd-sandbox#how-should-i-generate-the-credential-files-and-radicale-configuration), but I'm not sure this would work nicely, and the generated password still needs to be passed back to the user securely.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83479
base-commit: 2fe492c198da46231700c8152f4c6ff885f1ef6b
