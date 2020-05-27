From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: php package does not consider anymore /etc/php.d/xxx.ini
Date: Wed, 27 May 2020 11:08:11 +0000
Message-ID: <89011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89011
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
PHP does not consider anymore ini files under /etc/php.d/

**To Reproduce**
```
environment.etc."php.d/shyim.ini" = {
    text = ''
      memory_limit=2G
          '';

    mode = "0777";
  };
```
php -i | grep memory_limit is still 128MB.
This did worked in previous channel

**Expected behavior**
I can override the default values

**Screenshots**


**Additional context**


**Notify maintainers**
@etu 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.13, NixOS, 20.09pre226148.0f5ce2fac0c (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(shyim): `"nixos-20.09pre226148.0f5ce2fac0c"`
 - channels(root): `"nixos-20.09pre226148.0f5ce2fac0c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nix

Maintainer information:
```yaml
attribute: php
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89011
