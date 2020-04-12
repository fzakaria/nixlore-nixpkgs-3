From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/systemd|filesystems: mount and evacuate /sys/fs/pstore using systemd-pstore
Date: Sun, 12 Apr 2020 12:43:13 +0000
Message-ID: <85073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85073
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Currently limited size pstores eventually fill up and logs of any panics stop being saved, making it harder to diagnose them. This enables the systemd-pstore service, which frees them automatically and adds them to the journal.

###### Design
We can't mount /sys/fs/pstore with the other special file systems, because at that time the kernel hasn't loaded the pstore module yet.
systemd cannot mount virtual file systems that expose APIs, so we can't use a mount unit.
Instead we just create a <del>very simple</del> systemd service that does the job.

On systems without pstore I expect the modprobe service to fail, which doesn't look nice in the journal, but I'm not aware of a good alternative.

Left for another time is making usage of the EFI variable pstore optional, which it currently is not even without this PR (this one just adds the vacuuming instead of only dumping into it).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85073
base-commit: fe50cb0ee149ab86277ab16a9f0fdd480df43eb2
