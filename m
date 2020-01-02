From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: thunderbird: build fails if enableOfficialBranding = true
Date: Thu, 02 Jan 2020 01:55:01 +0000
Message-ID: <76807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76807
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`thunderbird` does not build with `enableOfficialBranding = true`.

**To Reproduce**
1. in `configuration.nix`, use 
```
environment.systemPackages = with pkgs; [
  (thunderbird.override { enableOfficialBranding = true; })
];
``` 

2. observe rebuild failing with:
```
$ nixos-rebuild switch                                               ~
building Nix...
building the system configuration...
error: attribute 'proprietary' missing, at /nix/var/nix/profiles/per-user/root/channels/nixos/pkgs/applications/networking/mailreaders/thunderbird/default.nix:203:38
(use '--show-trace' to show detailed location information)

```

**Expected behavior**
The build should go through, producing a thunderbird with normal logos.

**Additional context**
Maybe related to #75904.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.6, NixOS, 19.09.1686.69ed29f5f41 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: thunderbird
# a list of nixos modules affected by the problem
module: 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76807
