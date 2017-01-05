From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] skype: paxmark to fix execution on PaX-enabled kernels
Date: Thu, 05 Jan 2017 22:30:07 +0000
Message-ID: <21694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21694
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change


###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Interestingly, my first attempt had 'paxmark' occurring after patchelf touched the binary but that
resulted in an error complaining that the file was not a valid executable:

```
file /nix/store/9ambl5f70zjmv8q3nckf48j1ii8dl7pl-skype-4.3.0.37/libexec/skype/skype is not a valid ELF executable (invalid SHT_ entry:1)
```

Is this a known problem? Anyway running paxmark first seems to work properly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21694
base-commit: 8d029efdfde39dae8456fe20e25c77ac80ba53ce
