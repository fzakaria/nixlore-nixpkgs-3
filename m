From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `/etc` handling (`overlayfs`, with case study on a non-NixOS Nix-based system)
Date: Mon, 17 Apr 2017 13:31:54 +0000
Message-ID: <24967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24967
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Current NixOS practice

Currently, NixOS activation spends non-negligible amount of time traversing `/etc` for dangling `/etc/static` links. Also, when new entries are added, `/etc` is refilled non-atomically.

### Proposed solution

What I use on my current system (which is not NixOS but uses NixPkgs and reuses some parts of the NixOS tooling) is the following construction:

`/bin`, `/usr`, `/etc/` are symlinks into `/run/current-system/global`

`/run/current-system/global/{bin,usr,etc-static}` are just statically built somehow.

`/run/current-system/global/etc` (target of `/etc` symlink) is again a symbolic link to (say) `/var/etc-overlay/[system-hash]/`

`/var/etc-overlay/[system-hash]/` is an `overlayfs` union mount of the corresponding system's `global/etc-static` from Nix store and `/var/etc` that keeps the non-Nix-managed parts. `overlayfs` also wants a so-called `workdir` which I put into `/var/etc-workdir/[system-hash]/`. Maybe putting the `overlayfs` magic into `/run` is a better idea long term, though.

During activation, an `-t overlay` mount is established before the `current-system` link switch, and when the link gets updated, the new mount becomes the current one automatically.

### Drawbacks

Currently, I don't see any append-only mode for `overlayfs` (`aufs` does have one). So, opening one of the read-only files as root will create a copy in `/var/etc` and allow changes.

Also, if there is a pre-existing copy in `/var/etc`, it will take precedence (again, `aufs` can be configured otherwise, but has its own drawbacks)

The current solution requires explicit replacement of the symlink (slightly more resilient), but cannot stop such replacement.

### Pitfalls of a wrong implementation

Two layers of `/etc` link are actually necessary in this construction as-is. One could just use a mountpoint inside store, but `nix-store --gc` will happily recursively remove files on an `overlayfs` mounted inside the store path it collects (should Nix behaviour be changed here, too?)

Another option would be using a staging ground in `/run` or `/var` per-system-generation and point `/run/current-system` link there, but having `/run/current-system` point into store simplifies GC root management.

### Side benefits for Nix-based system coexistence

Multiple Nix-based systems having different ideas about proper `/etc/` management but agreeing that `/etc/` is a symlink to `/run/current-system/global/etc` can be used on the same store and the same root FS without interfering too much; `/etc/` management as done by NixOS right now has more state.

### People who pushed me to write it as an issue as is

@copumpkin @grahamc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24967
