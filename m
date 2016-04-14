From: "benwbooth" <benwbooth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] sssd: init at 1.13.3
Date: Thu, 14 Apr 2016 17:44:28 +0000
Message-ID: <14697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14697
X-GitHub-Login: benwbooth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

autofs: add ldap support
glibc: add default and system lib folders to ld.so.conf
ding-libs: init at 0.5.0
jade: init at 1.2.1
perlPackages.Po4a: init at 0.47
## perlPackages.TextWrapI18N: init at 0.06

Fixes #11407.
# Notes

This is a set of nix expressions to build [SSSD](https://fedorahosted.org/sssd/), RedHat's identity and authentication daemon. We're using this at my work, so I wanted to get it packaged in NixOS. I've tested the changes out on my NixOS VM, and login, ssh login, su, sudo, automount maps, etc. seems to work just like on my ArchLinux VM.

This package had a lot of dependencies that weren't in nixpkgs, so I had to add them. Some of the packages use docbook for building documentation. I ended up having to do a lot of juggling with the SGML_CATALOG_FILES variable to get everything to compile correctly, because of the non-standard way Nix stores catalog XML files, and some deficiencies in the configure scripts.

By far the most troublesome/controversial change I made in this pull request is adding `/nix/var/nix/profiles/default/lib` and `/nix/var/nix/profiles/system/sw/lib` to the (previously unused) `${pkgs.glibc}/etc/ld.so.conf` lookup. I had to do this in order to get glibc to find the libnss_sss.so file. The libnss_sss.so file is required in order to get the "sss" entries in the `nsswitch.conf` file working. glibc uses the dynamic linker to find the libnss_\* files. See #1868 for more information.

I thought about a few other approaches, such as using LD_LIBRARY_PATH, but that would mean either wrapping every program which can use glibc for user/password lookup (sshd, perl, python), or adding LD_LIBRARY_PATH to /etc/profile, which wouldn't work when nix is used on non-NixOS systems.

Another idea I had was to simply add sssd as a dependency to glibc, and copy the libnss_sss.so file in as a `postInstall` step in glibc, but that created an infinite loop when trying to build glibc.

So I guess modifying glibc means basically rebuilding _everything_. When I tested out these changes on my NixOS VM, rather than wait days for everything to re-compile, I instead re-mounted /nix/store as read-write, and just added the ld.so.conf and ld.so.cache files to the glibc folder in the nix store. Since I'm not actually patching glibc at all, I figured this was a good enough test.

My proposed ld.so.conf file puts `${pkgs.glibc}/lib` first in the lookup list, so dynamic linker lookup should work mostly the same as it did before. I just added `/nix/var/nix/profiles/system/sw/lib` and `/nix/var/nix/profiles/default/lib`, so that the dynamic linker also searches those paths if it doesn't find what it's looking for the the glibc's lib folder. 

This is a pretty big change, and since this is only my second package submission, my hope is that the NixOS main contributors can look over this change carefully and let me know if what I'm proposing could potentially break people's systems. 

I did not add an option to generate the sssd.conf file from the user's configuration.nix file, since the sssd.conf file is required to be readable by root only. Putting it in configuration.nix, which is world-readable, would make those permissions pointless.

I should also mention that running the `passwd` command to try and change a LDAP user's password doesn't seem to work. It also doesn't work on my ArchLinux box with the stock SSSD package installed, so I'm not sure if this is just a deficiency in SSSD, or a problem with my sssd.conf configuration file. If anyone has any idea if it's possible to fix this, please let me know.

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14697
base-commit: 8bfff4282fd0e85be45699fc58ee283c1c4f9966
