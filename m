From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] fail2ban: 0.10.5 -> 0.11.1
Date: Mon, 02 Sep 2019 09:20:25 +0000
Message-ID: <67931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67931
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update package to version 0.11.1.
Update service configuration and add options bantime-increment.

In PR created symlinks to files:
```
/etc/fail2ban/fail2ban.conf
/etc/fail2ban/jail.conf
/etc/fail2ban/paths-common.conf
/etc/fail2ban/paths-debian.conf
```
And all changes are generated to files:
```
/etc/fail2ban/fail2ban/fail2ban.local
/etc/fail2ban/fail2ban/jail.local
```
See https://github.com/fail2ban/fail2ban/wiki/Proper-fail2ban-configuration

The result is a configuration example with nftables
```
  services.fail2ban = {
    enable = false;
    package = pkgs.fail2ban_0_11;
    packageFirewall = pkgs.nftables;
    banaction = "nftables-multiport";
    banaction-allports = "nftables-allport";
    bantime-increment.enable = true;
    ignoreIP = [ "192.168.0.0/16" ];
    daemonConfig = ''
      [Definition]
      loglevel     = DEBUG
      logtarget    = SYSLOG
      socket       = /run/fail2ban/fail2ban.sock
      pidfile      = /run/fail2ban/fail2ban.pid
      dbfile       = /var/lib/fail2ban/fail2ban.sqlite3
    '';
    jails = {
      sshd = ''
        maxretry = 2
        mode     = aggressive
      '';
    };
  };
```
Result
`fail2ban-client status`
```
Status
|- Number of jail:      1
`- Jail list:   sshd
```
`nft list chain inet filter input`
```
table inet filter {
        chain input {
                type filter hook input priority filter; policy drop;
                tcp dport { 22 } ip saddr @f2b-sshd reject
...
        }
}
```
`nft list set inet filter f2b-sshd`
```
table inet filter {
        set f2b-sshd {
                type ipv4_addr
                elements = { 49.88.112.77, 49.88.112.85,
                             49.88.112.90, 51.75.64.86,
                             51.77.211.94, 92.63.194.26,
                             113.22.213.202, 183.131.82.99,
                             193.32.163.182, 218.98.26.168,
                             218.98.26.178, 218.98.40.142,
                             222.186.15.160, 222.186.30.165,
                             222.186.42.241, 222.186.52.124 }
        }
}

```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67931
base-commit: 274d02e4776d0b8b1884b57e7e6454223a9abb13
