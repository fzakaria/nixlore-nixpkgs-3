From: "benwbooth" <benwbooth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xe-guest-utilities: init at 6.2.0
Date: Tue, 29 Mar 2016 18:02:38 +0000
Message-ID: <14305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14305
X-GitHub-Login: benwbooth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

cc @benwbooth
# Notes:

I'm using NixOS at work, where we use Citrix Xen as our VM Host. The xe-guest-utilities allows me to query the Xen host for IP addresses of VMs, a crucial feature for me, which is why I went through the trouble of packaging this.

I based this off of the [xe-guest-utilities](https://www.archlinux.org/packages/community/x86_64/xe-guest-utilities/) ArchLinux package. Citrix seems to require a login to download the files, so ArchLinux keeps a copy on their servers. This expression downloads the source from the Arch Linux servers, I'm not sure if that's a problem or if there's a better place to put the source files.

I did not add the services to the `nixos/modules/virtualisation/xen-domU.nix` and did not add the module to the `module-list.nix`. Since this is a new module I think it should be completely opt-in, at least until it gets more testing.

I've tested it so far on my NixOS VM, and I am able to query for IP addresses now. 

I had trouble running the `nox-review wip` command. I'm not sure if this is because I already made the commit before I ran the command. It says this:

```
==> We're in a git repo, trying to fetch it
error: The following untracked working tree files would be overwritten by checkout:
```

and then proceeds to list all the files in my local nixpkgs tree. This is my first package submission so I'm still learning the Nix way of doing things.

Please let me know if there's any corrections to be made or problems. Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14305
base-commit: 18918507f2f0cf1edc9c2fa43656acf4e62d70cb
