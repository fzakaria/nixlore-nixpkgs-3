From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Setting unFree for overriden, pinned packages
Date: Mon, 12 Sep 2016 08:03:15 +0000
Message-ID: <18527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18527
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far I was used to override some packages by using a future version of nixpkgs, e.g.:

```
pkgs: let
  inherit (pkgs) callPackage;
  fetchNixPkgs = { rev, sha256 }:
  pkgs.fetchFromGitHub {
    inherit sha256 rev;
    owner = "jokogr";
    repo = "nixpkgs";
  };
  pinnedPkgs = import (fetchNixPkgs {
    rev = "b4e2b6bc6aac50094dad02a01d34d0aaca7eb3f4";
    sha256 = "03c54sfnkrcp833wd9xq98lf5f4rq32mibpzlc1chypj52kmvgy8";
  }) {};
in {
  inherit (pinnedPkgs) texlive idea;
}
```

Although TeXLive is working as intended, pulling idea-ultimate shows the following error message:

```
error: Package ‘idea-ultimate-2016.2.4’ in ‘/nix/store/haawb90f29ick4frkfz3q9g9rxclb77n-nixpkgs-b4e2b6bc6aac50094dad02a01d34d0aaca7eb3f4-src/pkgs/applications/editors/idea/default.nix:33’ has an unfree license (‘unfree’), refusing to evaluate.
a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.nixpkgs/config.nix.

(use ‘--show-trace’ to show detailed location information)
```

Of course, I have already set `nixpkgs.config.allowUnfree = true;` in the configuration, but it seems to be ignored. Any ideas?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18527
