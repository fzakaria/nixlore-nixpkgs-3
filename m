From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iptables: Issues with additional chains (iptables -N)
Date: Sat, 07 Jan 2017 16:27:58 +0000
Message-ID: <21737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21737
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The [`services.networking.firewall`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/firewall.nix) module only flushes and deletes the following chains: "nixos-fw nixos-fw-accept nixos-fw-log-refuse nixos-fw-refuse FW_REFUSE" (I don't know why FW_REFUSE is in there btw) using the following code:
```
    # Flush the old firewall rules.  !!! Ideally, updating the
    # firewall would be atomic.  Apparently that's possible
    # with iptables-restore.
    ip46tables -D INPUT -j nixos-fw 2> /dev/null || true
    for chain in nixos-fw nixos-fw-accept nixos-fw-log-refuse nixos-fw-refuse FW_REFUSE; do
      ip46tables -F "$chain" 2> /dev/null || true
      ip46tables -X "$chain" 2> /dev/null || true
    done
```

This causes problems when adding new chains (e.g. "networking.firewall.extraCommands = "iptables -N demo-fw") since this fails after running `nixos-rebuild switch` for the second time (and making changes so that the firewall derivation will be build again). Also the additional chains won't be flushed which results in these chains getting duplicate rules.

I would suggest solving this by flushing all chains followed by deleting all chains (they must be empty before we can delete them). This can be done by simply running the following two commands:
```bash
ip46tables -F
ip46tables -X
```

If there are no objections I could also create a PR for that :smile:

### Steps to reproduce

Do the following:
1) Add `networking.firewall.extraCommands = "iptables -N demo-fw"` to your `configuration.nix`
2) Run `nixos-rebuild test` (or switch)
3) Make some changes to `networking.firewall.extraCommands` e.g.:
```
iptables -N demo-fw
iptables -I demo-fw -p tcp --dport 22 -i eth0 -j DROP
```
4) Re-run `nixos-rebuild test` (or switch)


## Technical details

* System: (NixOS: `16.09.1368.435b5f8` (but this affects all recent versions up to master))

PS: I really hope I haven't missed a valid reason for this... :D

cc @edolstra @wkennington

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21737
