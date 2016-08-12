From: "uwap" <uwap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dovecot requires mailUser and mailGroup for sieve
Date: Fri, 12 Aug 2016 19:50:37 +0000
Message-ID: <17702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17702
X-GitHub-Login: uwap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When services.dovecot2.mailUser and services.dovecot2.mailGroup is not set, nixos-rebuild terminates with the type error "cannot coerce null to a string", when services.dovecot2.sieveScripts is set. The reason for it is in line 257 of the dovecot module:

```
chown -R '${cfg.mailUser}:${cfg.mailGroup}' '${stateDir}/sieve'
```

mailUser and mailGroup default to null.

One way to solve this could be to default to the dovecot user and group when no virtual mail user was set.
### Steps to reproduce

Set services.dovecot2.mailUser or services.dovecot2.mailGroup to the default and then set services.dovecot2.sieveScripts to anything other than {}.
## Technical details
- System: 16.09pre / Master
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17702
