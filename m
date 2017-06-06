From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cyrus-sasl: Add saslauthd service and LDAP support
Date: Tue, 06 Jun 2017 11:09:08 +0000
Message-ID: <26419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26419
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I'm currently trying to set up a mail server (well, just a forwarder) with LDAP and Postfix. To this end, I've had to add support to the saslauthd service to NixOS, along with (optional, off-by-default) LDAP support.

I removed the --with-configdir to allow configs to be tucked in `/etc/sasl2` along with the default location (`$plugindir`). This is necessary to allow configuring cyrus-sasl's behavior for some apps. For instance, I configure postfix's sasl2 with : 

```
environment.etc."sasl2/smtpd.conf".text = ''
pwcheck_method: saslauthd
mech_list: PLAIN LOGIN
'';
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
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26419
base-commit: c0b1e8a5fb174cd405dcca9f7fec275714ad9f4b
