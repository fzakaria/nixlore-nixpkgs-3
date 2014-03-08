From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't rebuild with the manual: "The manual appears to depend on the location of Nixpkgs" ...
Date: Sat, 08 Mar 2014 14:50:38 +0000
Message-ID: <1898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1898
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I run `nixos-rebuild switch` with nixpkgs c4d5757 I get the error below. I do have my nixpkgs repo in /etc/nixos/nixpkgs, so perhaps this is something peculiar to my local set up rather than a bug, but I haven't had this problem before.

I can work around this by disabling the manual with "services. nixosManual.enable = false";

Thousands of lines like this:

> ```
>       <string value="/etc/nixos/nixpkgs/nixos/modules/config/ldap.nix" />
>       <string value="/etc/nixos/nixpkgs/nixos/modules/config/ldap.nix" />
>       <string value="/etc/nixos/nixpkgs/nixos/modules/config/ldap.nix" />
>       <string value="/etc/nixos/nixpkgs/nixos/modules/config/ldap.nix" />
>       <string value="/etc/nixos/nixpkgs/nixos/modules/config/ldap.nix" />
>       <string value="/etc/nixos/nixpkgs/nixos/modules/config/ldap.nix" />
>       <string value="/etc/nixos/nixpkgs/nixos/modules/config/ldap.nix" />
>       <string value="/etc/nixos/nixpkgs/nixos/modules/security/pam.nix" />
>       <string value="/etc/nixos/nixpkgs/nixos/modules/config/users-groups.nix" />
>       <string value="/etc/nixos/nixpkgs/nixos/modules/virtualisation/libvirtd.nix" />
>       <string value="/etc/nixos/nixpkgs/nixos/modules/virtualisation/libvirtd.nix" />
>       <string value="/etc/nixos/nixpkgs/nixos/modules/virtualisation/libvirtd.nix" />
> ```
>
> The manual appears to depend on the location of Nixpkgs, which is bad
> since this prevents sharing via the NixOS channel.  This is typically
> caused by an option default that refers to a relative path (see above
> for hints about the offending path).
> builder for `/nix/store/i190k14cafqizly528905n3qycv260hl-options-db.xml.drv' failed with exit code 1
> cannot build derivation`/nix/store/26597m2xr1d16cnid1psaslk45d33sbd-nixos-manpages.drv': 1 dependencies couldn't be built
> cannot build derivation `/nix/store/kdd1pwm9bixjr5zjvnh2zn543fw8rapx-nixos-manual.drv': 1 dependencies couldn't be built
> cannot build derivation`/nix/store/791mdavcl2wcz8bdi50rwyh55nn3yy73-unit.drv': 1 dependencies couldn't be built
> cannot build derivation `/nix/store/6jwlmifppra0p08bfmdxp29z04bshiyq-system-path.drv': 1 dependencies couldn't be built
> cannot build derivation`/nix/store/9ib359p4i5wnwbr4zamhmhfmabw2mpyz-nixos-14.04pre-039df69.drv': 1 dependencies couldn't be built
> error: build of `/nix/store/9ib359p4i5wnwbr4zamhmhfmabw2mpyz-nixos-14.04pre-039df69.drv' failed

EDIT: formatting

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1898
