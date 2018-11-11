From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: use of meta.tests causes evaluation errors
Date: Sun, 11 Nov 2018 12:57:14 +0000
Message-ID: <50230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50230
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/44439 adds `meta.tests` to `dovecot`, but that attribute is not supported by Nix and causes evaluation errors, i.e.:

~~~
$ nix-env -qaP --meta --json  >/dev/null
derivation 'dovecot-2.3.3' has invalid meta attribute 'tests'
derivation 'opensmtpd-6.4.0p1' has invalid meta attribute 'tests'
~~~

This output breaks several scripts of mine (for updating the Haskell package set) and I would kindly request to make those warnings disappear one way or another.

Ping: @Ekleog, @timokau

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50230
