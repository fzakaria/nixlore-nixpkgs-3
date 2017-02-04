From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postfix service: don't empty local_recipient_maps
Date: Sat, 04 Feb 2017 11:59:21 +0000
Message-ID: <22431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22431
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

From Postfix documentation:

> With this setting, the Postfix SMTP server will not reject mail with "User
> unknown in local recipient table". Don't do this on systems that receive mail
> directly from the Internet. With today's worms and viruses, Postfix will become
> a backscatter source: it accepts mail for non-existent recipients and then
> tries to return that mail as "undeliverable" to the often forged sender
> address.

However, I'm unsure that this is a right fix to do for everyone. Postfix can be configured in a multitude of ways: usually on my servers I set `local_recipient_maps` to a table with users, but perhaps for some other configurations this is not necessary.

Also this is a breaking change, but one that gives us more secure defaults.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22431
base-commit: f6ef6b56fe6c659c51b0b4b866e393aa285389b8
