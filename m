From: "tari" <tari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hhvm: missing libdwarf.so.1
Date: Thu, 08 Dec 2016 00:26:37 +0000
Message-ID: <20994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20994
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

HHVM is broken because it looks for libdwarf.so.1, while it looks like libdwarf only provides an unversioned libdwarf.so. It broke somewhere between 16.03 and 16.09, since it didn't start failing until I upgraded to 16.09.

Might be the same problem as #5072 since libdwarf has since been updated in 16.09 but not in 16.03.

### Steps to reproduce

Install HHVM.

```
$ hhvm
hhvm: error while loading shared libraries: libdwarf.so.1: cannot open shared object file: No such file or directory
```

## Technical details

nixos 16.09 - I don't have a precise version since I had to roll back. Verified issue exists in master as well.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20994
