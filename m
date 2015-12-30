From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Transparent VM-based cross-platform evaluation of nixpkgs
Date: Wed, 30 Dec 2015 16:01:07 +0000
Message-ID: <12039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12039
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be infeasible, but that's what the "feedback requested" field is for, right? :sweat_smile: 

Currently, all-packages.nix is a function accepting a `system` parameter. There's a whole system of `crossSystem` that I'm not touching right now, as I don't think this proposal affects any of it.

Basically, we have `libvirt` running on our two major platforms, Linux and Darwin. `qemu` doesn't work usefully on Darwin, which is why I'm trying to stay more generic, but we do have `xhyve` which works fine and should be pluggable into `libvirt`.

Could we just have a simple system that semi-transparently spins up a `libvirt` VM if you attempt to evaluate `nixpkgs` on a system other than your own? For example, we could have an attrset that provides VM images for a minimal NixOS distro, another one that can build a minimal Mac OS image (assuming you manually add the base image to the store, to avoid licensing issues, and run it on Mac hardware, which is legal and permitted). That way, I can ask my Mac-running-NixOS to build/test/run Darwin packages and ask my Mac-running-OSX to build Linux packages for me (for e.g., NixOps deployments). We could conceivably also use it to handle Windows builds, but I don't care about those as much right now. The builds would all end up in the host store and everything would otherwise be seamless. 

We'd basically be doing a deterministic Nix-flavored Vagrant and using it transparently. We could even expose that to the user!

It doesn't seem like we're that far off right now. `runInLinuxVM` is pretty close, but would just need to be generalized a bit, and plugged into the evaluation of `nixpkgs`.

Edit: TBC, if I were to make this into a concrete proposal, it would be:
- Generalize `runInLinuxVM` to use `libvirt` (or call it something else) and work on both Darwin and Linux. Would need to make sure it could share the host store.
- Keep a handful of minimal VM definitions around for it to run for different `system` values
- Add a shim to all-packages.nix that would call `runInLinuxVM`
- Make sure none of this produces different hashes than it would on the native platform

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12039
