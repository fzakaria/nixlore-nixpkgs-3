From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: write our hostname to /etc/hosts
Date: Thu, 01 Sep 2016 09:22:54 +0000
Message-ID: <18183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18183
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The fqdn of the machine should always be resolvable.
1. set `networking.hostName = "f.q.d.n";`
2. move your machine to a LAN where that machine name is not known
3. run `hostname --fqdn`
4. you will get: `hostname: Name or service not known`

I addition to the `hostname` command, other software that wants to look up the name will also fail without with something like:

```
in `getaddrinfo': getaddrinfo: System error (SocketError)
```

This PR writes out the hostName to /etc/hosts so it is always resolvable.

Additionally, we need to keep it on 2 lines, as `hostname --fqdn` will otherwise return `localhost` instead of the actual name.

I'm not enough of a network guru to see if there are any downsides to this...
###### Things done
- [X] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18183
base-commit: ecbb932957a92212423eb4fa3ea29ae0ba272ef6
