From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] libredirect: Add support for Darwin
Date: Sun, 11 Nov 2018 18:33:25 +0000
Message-ID: <50246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50246
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The library can be used also on Darwin using it like this:

```
NIX_REDIRECTS='foo=bar' \
DYLD_INSERT_LIBRARIES=${libredirect}/lib/libredirect.so \
DYLD_FORCE_FLAT_NAMESPACE=1 \
some_program
```

So let's actually not hardcade gcc and add Darwin to `meta.platforms`.

No other changes seem to be required.

Cc: @zimbatm, @edolstra, @dezgeg, @copumpkin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50246
base-commit: 49df3150c71aee580c9a04c3482ad4b7d0552516
