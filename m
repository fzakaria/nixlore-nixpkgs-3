From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux.overrideAttrs loses passthru
Date: Sat, 17 Mar 2018 13:55:33 +0000
Message-ID: <37249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37249
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #36987 it was explained that it's the specifics of the linux expression that causes it to lose passtru with overrideAttrs:

```
self: super: {
  linux = super.linux.overrideAttrs (oldAttrs: {
    # actual overrides
  });
}
```

This fails on NixOS, because it relies on passthru to ensure that certain important features are available.
Of course, we can always plumb it by hand...

```
self: super: {
  linux = let old = super.linux; in old.overrideAttrs (oldAttrs: {
    passthru = old.passthru;
    # actual overrides
  });
}
```

It would be nice if `linux.overrideAttrs` behaved in a predictable manner so this is not necessary.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37249
