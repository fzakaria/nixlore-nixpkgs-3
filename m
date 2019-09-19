From: "nmattia" <nmattia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libressl: no static archives generated
Date: Thu, 19 Sep 2019 15:53:06 +0000
Message-ID: <69104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69104
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`libressl` builds do not produce static libraries (`.a` files).

**Additional context**

This is due to [`"-DBUILD_SHARED_LIBS=ON"`](https://github.com/NixOS/nixpkgs/blob/6ff8b675e0c2730e54f95d232a93e5b01813f389/pkgs/development/libraries/libressl/default.nix#L18). Ideally we should have both `.a` and `.so/dylib`.

A workaround:

``` nix

  # These are used by various targets
libressl.overrideAttrs (oldAttrs: {
      cmakeFlags =
        self.lib.filter (f: f != "-DBUILD_SHARED_LIBS=ON") oldAttrs.cmakeFlags;
    }
  )
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69104
