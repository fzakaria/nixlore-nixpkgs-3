From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_httpd:_added_serviceExpression_which_extends_the_se?= =?utf-8?q?rviceType_concept_=E2=80=A6?=
Date: Sun, 29 Jan 2017 15:47:49 +0000
Message-ID: <22269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22269
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

with this change **one can supply a httpd module as mediawiki.nix from outside of nixpkgs** which makes extending httpd much easier during development and deployment:

# example usage

```
  services.httpd = {
        enable = true;
        adminAddr = "admin@example.org";

        hostName = "example.org";
        extraSubservices =
        [ 
          { 
            serviceExpression=./httpd-module-nextcloud.nix;
            urlPrefix = "/nextcloud";
            dbPassword = "hallo";
            adminPassword = "mysuperpassword";
            trustedDomain="example.org";
          }
        ];
      };
  ...
```

**note:** this change only extends httpd abstraction and also changes the precedence: svc.function >  serviceExpression > serviceType

this patch is a huge relief as it makes httpd extensions trivial and one does not have to manage a nixpkgs checkout for simple httpd module tests/extensions.

#  Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] OS X
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22269
base-commit: a8b69884669298f39703817438a9393ca9fa5ebd
