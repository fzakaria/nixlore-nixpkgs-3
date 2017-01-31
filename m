From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] NFS improvements
Date: Tue, 31 Jan 2017 00:32:20 +0000
Message-ID: <22303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22303
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This moves us to using upstream rpcbind and nfs-utils systemd units, adding a lot of services in the process. It also enables Kerberos support in nfs-utils, so hopefully we are very close to having NFSv4 working now (I haven't yet tried to set it up though).

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Tested with my NFSv3 setup, works fine (however a reboot was needed, not sure why).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22303
base-commit: 9d6a55aefd771f047d2aa3085c9a3f8a2f452333
