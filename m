From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fail2ban module configuration: Fatal: can't open lock file /run/xtables.lock: Read-only file system
Date: Tue, 28 Jan 2020 23:20:38 +0000
Message-ID: <41422.c579520237@nixpkgs.nixlore.dev>
In-Reply-To: <41422@nixpkgs.nixlore.dev>
References: <41422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41422#issuecomment-579520237
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled across this problem and found the (suspected) culprit in my case.

As I disabled the firewall, `fail2ban` was not able to use `iptables` (which is used in the configuration for the default SSH jail, [see here](https://github.com/NixOS/nixpkgs/blob/6d9a4a615ee2706047c2cec3acc61d2cfbffdb0b/nixos/modules/services/security/fail2ban.nix#L143-L148)).

---
```
{
  users.users.root.password = "test";

  networking.firewall.enable = false;
  
  services = {
    fail2ban.enable = true;
    openssh.enable = true;
  };
}
```
Save it as `mwe.nix` and run this to test it in a VM
```
$(nix-build '<nixpkgs/nixos>' -A vm -I nixos-config=./mwe.nix)/bin/run-nixos-vm
```
When failing to login over SSH (use the non-loopback IP in the VM, as localhost is whitelisted by default), the error messages presented by @coretemp (and some more) appears in the journal and the IP is not banned (as not firewall is present to enforce the ban).
Enabling the firewall results in everything working as expected.

---

It might make sense to issue a warning (or assertion) when fail2ban is enabled, but the firewall is disabled.
