From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/fail2ban: Make default settings optional/changable
Date: Wed, 05 Jun 2019 14:15:35 +0000
Message-ID: <62734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62734
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'd like to use settings for the DEFAULT and ssh-iptables jails that differ from those automatically set by the module, but there's currently no (easily discoverable?) way of doing so.
https://github.com/NixOS/nixpkgs/blob/92a047a6c4d46a222e9c323ea85882d0a7a13af8/nixos/modules/services/security/fail2ban.nix#L130-L148

When specifying different lines, the original ones get appended and override any duplicate setting.

I think wrapping these default jail definitions with `mkDefault` (which would have the drawback of throwing all default settings out the window if users want only 1 thing changed) or making more options for the most common settings + "extraConfig" would be better. :slightly_smiling_face: 


### Steps to reproduce
1)
```nix
services.fail2ban = {
  enable = true;
  jails.DEFAULT = ''
    bantime = 1d;
  '';
}
```
2) Check `/etc/fail2ban/jail.conf`.

There will be 2 `bantime` lines and the first one (yours) will get discarded during executing in favour of the second (default) one.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `x86_64-linux`
 - host os: `Linux 5.1.5, NixOS, 19.03.172745.37698198717 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(bt1cn): `""`
 - channels(root): `"nixos-19.03.172745.37698198717"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62734
