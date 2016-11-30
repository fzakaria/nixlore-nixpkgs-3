From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] login test: Create and use direct reads of the TTY contents.
Date: Wed, 30 Nov 2016 05:10:20 +0000
Message-ID: <20808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20808
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The `login` test for 16.09 has been failing lately, for no good reason. It appears that the typing for the username `alice` is too soon, causing this failure. This is hard to test, since it depends on the system being under load.

I added test primitives to access the raw TTY memory and see what is on the TTY. This could possibly be used to stabilize other tests, too.

Here is an example of where the retry helped prevent a race condition:

```
machine: sending keys ‘alice
’
machine: sending monitor command: sendkey a
machine: sending monitor command: sendkey l
machine: sending monitor command: sendkey i
machine: sending monitor command: sendkey c
machine: sending monitor command: sendkey e
machine: sending monitor command: sendkey ret
machine: waiting for login: alice to appear on tty 2
machine: running command: fold -w 80 /dev/vcs2
machine: exit status 0
machine: running command: fold -w 80 /dev/vcs2
machine: exit status 0
```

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
GitHub: https://github.com/NixOS/nixpkgs/pull/20808
base-commit: 0028abeb4ed1432b99c0b977825c577b3baff3d1
