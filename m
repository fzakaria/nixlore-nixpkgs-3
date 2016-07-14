From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] caddy service: add option to change ACME certificate authority
Date: Thu, 14 Jul 2016 21:09:54 +0000
Message-ID: <16969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16969
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

i want to set the ca to the staging ca of letsencrypt.

```
  services.caddy = {
    enable = true;
    ca = "https://acme-staging.api.letsencrypt.org/directory";
    email = "me@domain.net";
    config = ''
    import /var/www/domain.net/web/Caddyfile
    '';
  };
```

there might be other ACME CAs in the future.

also "Agree to Let's Encrypt Subscriber Agreement"
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @angus-g

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16969
base-commit: afcf3176ec9dcb3fe6d00c7161d592b52a04203c
