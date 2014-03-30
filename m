From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: nixos-assimilate: Turn currently running system into NixOS
Date: Sun, 30 Mar 2014 22:28:07 +0000
Message-ID: <2079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2079
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This command would not only be very useful for users to switch to NixOS but also would get [NixOps](https://github.com/NixOS/nixops) to support a large variety of different hosters. Also this would simplify the Hetzner bootstrapping process.

The implementation would look like this:
- Gather hardware, networking and maybe partition information.
- Evaluate configuration and build NixOS system.
- Inject a initrd+kernel somewhere in the current system (maybe search for a continuous region within the free disk space).
- Overwrite boot loader with pointers to the injected initrd+kernel.
- Sync
- `reboot -f`
- Erase disk and repartition (at least in the first implementation of `nixos-assimilate`, because detecting available partitions and reusing them could become quite difficult).
- Create filesystems and mount.
- Copy closures into the new filesystem layout.
- `pivot_root` into the new system and bootup NixOS.

In order to properly (re)partition, we need to do the refactoring of [nixpart](https://github.com/aszlig/nixpart) to first of all not be based on kickstart syntax and also have a sane way to specify filesystem layouts.

`nixpart` is based on [blivet](https://fedoraproject.org/wiki/Blivet), which works with partitioning information in a tree-like structure and also is able to detect existing filesystem layouts, so it's perfectly suited to work with Nix expressions.

That means we need to refactor `nixpart` to use Nix expressions to specify the filesystem layout and remove all kickstart-related stuff (kickstart is more than just a way to specify partitioning and has dependencies and complexity which we really don't need).

And of course, before we could do that, we need to come up with a sane layout for specifying partitions, possibly something that would blend in seamlessly with the `fileSystems` attribute set.

This possibly affects/fixes NixOS/nixops#168 and #1080.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2079
