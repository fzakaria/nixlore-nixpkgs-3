From: "boogewooge" <boogewooge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Usage of the option `services.xserver.extraLayouts` makes builds fail
Date: Fri, 20 Dec 2019 14:34:11 +0000
Message-ID: <76102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76102
X-GitHub-Login: boogewooge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Having the option `services.xserver.extraLayouts` defined in configuration.nix lets rebuilds fail.

**To Reproduce**
Steps to reproduce the behavior:
1. Create a layout file as suggested in https://nixos.org/nixos/manual/index.html#custom-xkb-layouts.
2. Add
```
services.xserver.extraLayouts.us-greek = {
  description = "US layout with alt-gr greek";
  languages   = [ "eng" ];
  symbolsFile = /path/to/us-greek;
}
```
to configuration.nix. (with the correct path for the symbolsFile of course)

3. nixos-rebuild switch

**Additional context**
I've pasted the last few lines of the stdout of `nixos-rebuild switch` here https://hastebin.com/ifadizisoc.bash. 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.90, NixOS, 19.09.1629.ce54d9601ea (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(boogie): `""`
 - channels(root): `"nixos-19.09.1647.2e73f72c87e, nixos-unstable-20.03pre200231.7827d3f4497, nixos1609-16.09.1943.25f4906da6, nixos1903-19.03.173651.ca6b6595392, nixos1909-19.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module: services.xserver.extraLayouts
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76102
