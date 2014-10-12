From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Get rid of md5 support for fixed-output derivations
Date: Sun, 12 Oct 2014 11:59:15 +0000
Message-ID: <4491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4491
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're in 2014 and even universities have a course where students forge md5 hashes of files.

Biggest usage of md5 hashes in nixpkgs is python, followed by libreoffice (scripted install).

```
$ git grep "md5 ="|grep -v libreoffice | grep -v python-|grep -v redhat|grep -v suse|wc -l                                                                                                        
141

$ git grep "md5 =" pkgs/top-level/python-packages.nix | wc -l
273
```

Observations:

_nix-prefetch- should print out multiple hashes together with fetch functions supporting and verifying all of specified hashes_ 

Q/A:

_it is considered best practice to use it when that's what upstream provides_

That's a very bad security practice. It trades user security for few seconds of maintainer time.

TODO
- [x] libreoffice uses md5 during generation
- [x] `pkgs/games/steam/runtime-generated.nix` uses md5 during generation
- [x] 91 other derivations
- [x] deprecate md5 support
- [ ] revert https://github.com/NixOS/nixpkgs/commit/2ca883338389b7ab995924a0cab0211993bdf1da

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4491
