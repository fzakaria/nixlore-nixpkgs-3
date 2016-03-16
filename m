From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: icedtea not working in chromium
Date: Wed, 16 Mar 2016 17:06:56 +0000
Message-ID: <13966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13966
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least on my 15.09 stable system, the Java plugin in Chromium does not seem to work. I've followed the documentation to [enable the java plugin in Chromium](https://nixos.org/wiki/Enable_Browser_Plugins#Java) specifically by adding configuration to my `configuration.nix` like:

```
  nixpkgs.config = {
    allowUnfree = true;

    chromium = {
      enablePepperFlash = true;
      icedtea = true;
    };
  };
```

However, visiting http://www.java.com/en/download/installed.jsp shows that it's not installed. Looking at the derivation, it doesn't seem like the `icedtea` option even exists. Is there some reason for this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13966
