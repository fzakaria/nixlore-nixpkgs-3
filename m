From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghidraDev misc issues (WIP)
Date: Tue, 26 Mar 2019 16:11:36 +0000
Message-ID: <58382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58382
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: this issue isn't formatted well, I just needed to dump the info, will clean up later

The ghidraDev plugin works with a sufficiently new eclipse (4.10 I think?), which can be retrieved from a sufficiently new nixpkgs. There is a gdk problem currently causing a lot of segfaults, which is worked around by the unset.

`unset GDK_PIXBUF_MODULE_FILE; nix-shell -I "nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz" -p eclipses.eclipse-java`

_Originally posted by @deliciouslytyped in https://github.com/NixOS/nixpkgs/pull/56959#issuecomment-474289837_

- [ ] Creating a new Ghidra Module project will fail with `IOError: Failed to find skeleton directory.` if you use nix-build and specify a path like `/home/user/ghidra/result`. My hypothesis is that symlinks are not followed properly. Specifying a direct path to the nix store is successful.
- [ ] Deal with something like server/svrInstall and the other server dir stuff?
- [ ] TODO: add some sort of eclipse plugin output to the expression (its just a zip file in a subdir)
- [ ] TODO: ghidraWithPlugins ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58382
