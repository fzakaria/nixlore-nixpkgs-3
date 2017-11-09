From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mod_php pcre groups are broken with pcre.jit = true
Date: Thu, 09 Nov 2017 19:58:00 +0000
Message-ID: <31451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31451
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

    <?php
      preg_match('/(42)/', '42', $result);
      var_dump($result);
    ?>

Should dump, among other things, "42", but instead results in no match at all. This appears to happen whenever groups are used at all, but simple matches work (eg. '/\d\d/' or simply '/42/' will match '42')

This seems quite severe.

### Steps to reproduce

I've prepared a [nixos-test in a gist](https://gist.github.com/srhb/2d9f5354cdf16c96ec3356f4c5383303). It should fail when `pcre.jit` is set to `true` (the bug) and succeed when set to `false`.

## Technical details

* System: 18.03.git.292f605 (Impala)
* Nix version: 1.11.15
* Nixpkgs version: 292f605 (nixos-unstable)
* Sandboxing enabled: true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31451
