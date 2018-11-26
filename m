From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nspawn: Do not use makeUnit to create systemd.nspawn files, causes it to have bogus configuration options
Date: Mon, 26 Nov 2018 20:06:10 +0000
Message-ID: <51076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51076
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/5087dcf24759bf16fd3a7b1330b079d72404d7be/nixos/modules/system/boot/systemd-nspawn.nix#L94

It erroreousnly adds options like:
```
       systemd.nspawn.<name>.wantedBy
           Units that want (i.e. depend on) this unit. The standard way to make a unit start by default at boot is to set this option to [
           "multi-user.target" ]. That's despite the fact that the systemd.unit(5) manpage says this option goes in the [Install] section that
           controls the behaviour of systemctl enable. Since such a process is stateful and thus contrary to the design of NixOS, setting this
           option instead causes the equivalent inverse .wants symlink to be present, establishing the same desired relationship in a stateless way.

           Type: list of strings

           Default: [ ]

           Declared by:
               <nixpkgs/nixos/modules/system/boot/systemd-nspawn.nix>

```
Whilst `.nspawn` files are not unit files but _config_ files, and thus these options do not do anything sensible. It doesn't make sense to set up `wantedBy` symlinks

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51076
