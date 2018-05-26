From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Meta issue about kernel features dependencies
Date: Sat, 26 May 2018 17:14:56 +0000
Message-ID: <41103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41103
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I develop on a custom kernel so I like to keep its configuration tight to speed up compilation time.

I've recently been dealing with packages that wouldn't work without specific kernel features.

I would like to add to packages a field `kernelFeatures` or `requiredLinuxFeatures`.
```
mininet = stdenv.mkDerivation {
name="mininet";
...
requiredLinuxFeatures = [ "NETNS"  ]
}
```

When this package is added to configuration.nix it should check that the kernel config has "NETNS" enabled. I don't believe it's possible to enable it automatically yet since we don't know the dependencies between the different kernel features (setting CONFIG_NETNS should enable CONFIG_NET but we can't do that yet).
Checking is easier though since one can grep the config and look for NETNS value. 

Hopefully someone can build the kernel dependency into the structured linux config  https://github.com/NixOS/nixpkgs/pull/12158 


Examples:
 - usage of perf probe with modules may require COMPRESS off

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41103
