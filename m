From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: fix infinite recursion in isoImage.isoName
Date: Tue, 28 Apr 2015 03:13:16 +0000
Message-ID: <7601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7601
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`config.isoImage.isoName` was defined in terms of itself, whereas I think it was meant to be:

``` nix
"${config.isoImage.isoBaseName}.iso"
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7601
base-commit: 09602f7f39cddab281189e0d9e947797aceb2513
