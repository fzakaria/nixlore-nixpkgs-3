From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_nixcloud.email:_a_simple_yet_powerful_abstraction_f?= =?utf-8?q?or_a_basic_mailser=E2=80=A6?=
Date: Thu, 14 Sep 2017 10:24:07 +0000
Message-ID: <29366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29366
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation for this change

at nixcloud we refactored postfix, dkim, spamassassin, dovecot2 into a simple abstraction called `nixcloud.email` and also maintain that abstraction.

WARNING: we introduce a new namespace: `nixcloud.email` instead of `services.email` since we take responsibility for the changes. we are working on automated testing for this infrastructure as well and will upload this until the end of the year. this probably needs some discussion.

we are using this abstraction on lastlog.de already and it works fine except:

* dkim signatures can't be verified for some reason
* per user quotas don't work and we can't see why yet

we have a bunch of nice features:

* virtualMail user abstraction
* easy way to assign passwords for mail users declaratively
* optional greylisting
* optional spamassassin
* explicit ipv4/ipv6 support
* sieve filters working
* automated ACME (for example: mail.lastlog.de)
* helpful defaults to communicate with gmail and others
* catchall

upcoming features:

* spamassassin automated learning
* DNS automation
* nagios tests
* CI tests (using a nix file)

## WARNING
please do not merge this until these two PRs have been merged:

* https://github.com/NixOS/nixpkgs/pull/29364
* https://github.com/NixOS/nixpkgs/pull/29365

we already transformed postfix and spamassassin, see this PR:

* https://github.com/NixOS/nixpkgs/pull/27276
* https://github.com/NixOS/nixpkgs/pull/26470

other mission critical todos:

* https://github.com/NixOS/nixpkgs/issues/29414
* https://github.com/NixOS/nixpkgs/issues/29466

## example configuration

    let
      ipAddress = "8.19.10.3";
      ipv6Address = "201:48:11:403::1:1";
    in
    ...
      nixcloud.email= {
        enable = true;
        domains = [ "lastlog.de" "dune2.de" ];
        ipAddress = ipAddress;
        ip6Address = ipv6Address;
        hostname = "mail.lastlog.de";
        users = [
          # see https://wiki.dovecot.org/Authentication/PasswordSchemes
          { name = "js"; domain = "lastlog.de"; password = "{SHA256-CRYPT}$<<<removed by qknight>>>"; }
          { name = "foo1"; domain = "dune2.de"; password = "{PLAIN}asdfasdfasdfasdf"; }
        ];
      };

# thanks

many thanks to @uwap and @aszlig for their help with these patches!

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29366
base-commit: 14b833e5604fe8c60a0095fe2cbd632d0a61c0c0
