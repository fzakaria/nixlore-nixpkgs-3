From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Question: Why doesn't overrideAttrs preserve passthru?
Date: Wed, 14 Mar 2018 15:35:40 +0000
Message-ID: <36987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36987
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bet there's a good reason, but I can't figure it out.

This will fail as a NixOS kernel, because there are assertions in place in the module system that look for certain features in `passthru`:

```
self: super: {
  linux = super.linux.overrideAttrs (oldAttrs: {
    # actual overrides
  });
}
```

Of course, we can always plumb it by hand...

```
self: super: {
  linux = let old = super.linux; in old.overrideAttrs (oldAttrs: {
    passthru = old.passthru;
    # actual overrides
  });
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36987
