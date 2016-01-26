From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild switch fails
Date: Tue, 26 Jan 2016 18:11:30 +0000
Message-ID: <12629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12629
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on `nixos-unstable-small`. I've updated channel and run `nixos-rebuild switch`:

```
[root@nixos-master:~]# nixos-rebuild switch
building Nix...
error: getting status of вЂ/nix/store/x65bfds89675b1sgy6zn7k9msjbh19zc-modules/virtualisation/amazon-config.nixвЂ™: No such file or directory
(use вЂ--show-traceвЂ™ to show detailed location information)
error: getting status of вЂ/nix/store/x65bfds89675b1sgy6zn7k9msjbh19zc-modules/virtualisation/amazon-config.nixвЂ™: No such file or directory
(use вЂ--show-traceвЂ™ to show detailed location information)
error: evaluation aborted with the following error message: вЂThis version of Nixpkgs requires Nix >= 1.10, please upgrade! See https://nixos.org/wiki/How_to_update_when_Nix_is_too_old_to_evaluate_NixpkgsвЂ™
/nix/store/pv978avci7km39zb4hi1p9gin3ys03r4-nixos-16.03pre75763.bf605c1/nixos/nixpkgs/nixos/modules/installer/tools/nixos-rebuild.sh: line 259: return: /nix/store/xryr9g56h8yjddp89d6dw12anyb4ch7c-nix-1.10: numeric argument required
```
1. Seems like it cannot build `nix`. 
2. The help message is wrong: `nixos-rebuild` doesn't use `nix` from environment, so installing it won't help in this case (`nixos-rebuild` uses hardcoded nix-1.9)
3. Any way to upgrade the system?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12629
