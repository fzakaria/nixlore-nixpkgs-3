From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add 'newlib' libc as extra libc
Date: Sat, 29 Sep 2018 18:30:00 +0000
Message-ID: <47533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47533
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This is the main difference between our GCC toolchains and the gcc-arm-embedded stuff. They use this target:

```
arm-none-eabi
```

and it should be about equivalent to this:

```
  arm-embedded = rec {
    config = "arm-none-eabi";
    platform = platforms.armv7l-hf-multiplatform;
    libc = "newlib";
  };
```

Related to #39087.

/cc @ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47533
