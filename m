From: "voobscout" <voobscout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualisation/containers.nix - Typo in param separator for systemd-nspawn "--capability" option
Date: Sat, 02 Nov 2019 13:53:54 +0000
Message-ID: <72585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72585
X-GitHub-Login: voobscout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**A typo in params separator**
Instead of a comma (",") there is an empty space, hence systemd-nspawn is unable to properly parse the arguments.
https://github.com/NixOS/nixpkgs/blob/aa344e3ceaa5c4b3f6f0f9bc4980466dc0e0bb57/nixos/modules/virtualisation/containers.nix#L152

**To Reproduce**
```nix
{ ... }:
{
  containers.any.additionalCapabilities = [ "CAP_SYS_ADMIN" "CAP_NET_ADMIN" ]; 
}
```

**Expected behavior**
systemd-nspawn should be invoked with a comma as the capability params separator
```bash
--capability="CAP_SYS_ADMIN,CAP_NET_ADMIN"
```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.8, NixOS, 19.03.173630.705cd7f814b (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173630.705cd7f814b"`
 - nixpkgs: `/nix/store/kja47cva7a3n143bbcdla7xnwmnkq0fb-nixexprs.tar.xz`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
# a list of nixos modules affected by the problem
module:
- virtualisation/containers.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72585
