From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anki has test failures
Date: Tue, 04 Dec 2018 11:03:22 +0000
Message-ID: <51503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51503
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I get the following with the latest `nixos-unstable` channel:

```
../anki-2.1.6-beta1/tests/test_find.py:116: AssertionError
________________________________ test_findDupes ________________________________

    def test_findDupes():
        deck = getEmptyCol()
        f = deck.newNote()
        f['Front'] = 'foo'
        f['Back'] = 'bar'
        deck.addNote(f)
        f2 = deck.newNote()
        f2['Front'] = 'baz'
        f2['Back'] = 'bar'
        deck.addNote(f2)
        f3 = deck.newNote()
        f3['Front'] = 'quux'
        f3['Back'] = 'bar'
        deck.addNote(f3)
        f4 = deck.newNote()
        f4['Front'] = 'quuux'
        f4['Back'] = 'nope'
        deck.addNote(f4)
        r = deck.findDupes("Back")
>       assert r[0][0] == "bar"
E       IndexError: list index out of range
```

More tests are failing.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.2, NixOS, 19.03pre159472.80738ed9dc0 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(philipp): `""`
 - channels(root): `"nixos-19.03pre161545.7c73f53d836"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51503
