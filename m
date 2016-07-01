From: "YPares" <YPares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchgit: doesn't update when modifying rev
Date: Fri, 01 Jul 2016 13:28:29 +0000
Message-ID: <16645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16645
X-GitHub-Login: YPares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have a nix file containing this configuration

```
  version = "2_7_0";
  src = fetchgit {
    url = "git://git.hpdd.intel.com/fs/lustre-release.git";
    rev = "refs/tags/v${version}";
    sha256 = "1gsb6j5ak25y0hxrigg8pqgayyxidnfhjfg238b0m0jhg9drmihx";
  };
```

After nix-building it, then modifying version to "2_8_0", nothing is updated and it doesn't complain about sha256 not being right.
### Steps to reproduce
## Technical details
- System: Ubuntu
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre83147.df89584

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16645
