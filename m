From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perlPackages.NetPatricia and perlPackages.NetCIDRLite (new)
Date: Fri, 19 May 2017 08:47:31 +0000
Message-ID: <25908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25908
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add `Net::Patricia` perl module from CPAN, and also its dependency `Net::CIDR::Lite`.

This does not seem to actually work though. I install the `Net::Patricia` library but I only see the `Net::CIDR::Lite` library available. Anybody know what is wrong? (I have no perl background, doing this as a dependency for another project.)

```
$ nix-env -f ~/git/nixpkgs -i perl-Net-Patricia
installing ‘perl-Net-Patricia-1.22’

$ find -H ~/.nix-profile/lib/perl5/site_perl/5.24.1/Net
/home/luke/.nix-profile/lib/perl5/site_perl/5.24.1/Net
/home/luke/.nix-profile/lib/perl5/site_perl/5.24.1/Net/CIDR
/home/luke/.nix-profile/lib/perl5/site_perl/5.24.1/Net/CIDR/Lite.pm
```

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25908
base-commit: bde09a92c16d14664ad9a87f8d2dcf52df594854
