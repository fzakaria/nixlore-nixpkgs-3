From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nginx: make enabling SSL port-specific
Date: Sun, 16 Jul 2017 16:40:34 +0000
Message-ID: <27426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27426
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fix issues #27338, #27442, #25533 and possibly #23711

This PR implements @globin's [suggestion](https://github.com/NixOS/nixpkgs/pull/25604#issuecomment-299822827) about SSL:

* `addSSL`: add a listen port on *:443 keeping *:80 and every other address/port
* `onlySSL`: listen only on *:443
* `forceSSL`: redirects *:80 (and every other non-ssl port) to *:443

`addSSL` and `onlySSL` are mutually exclusive while `forceSSL` needs `addSSL`.

Moreover one can freely configure the virtual host using the `listen` option directly.

###### Things done

- [x] Tested via one or more NixOS test (nixos/tests/nginx.nix)
- [x] Tested `addSSL`, `onlySSL` and `forceSSL`
- [ ] Tested `enableACME`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I had to move out the default value for `config.nginx.virtualHost.<name>.listen` because I don't know how to access the configuration inside a submodule. Is there a way? I would like to see what's the default from `man configuration.nix` when possible.

cc @globin @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27426
base-commit: d4ef5ac0e962bd6604dda38617c4b98c77a62949
