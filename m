From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request (or bug?): make "enable allowUnfree" more clean about where $HOME is
Date: Fri, 16 Aug 2019 01:40:36 +0000
Message-ID: <66702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66702
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've often run `sudo nixos-rebuild switch` on a new install and gotten this message:
```
a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.
```

then did as it instructed to `~/.config/nixpkgs/config.nix`, without success, until I eventually figure out that `~` refers to `/root` in some scenarios.

Would there be a reason to not replace `~` with a direct path in the error message?

---

(is this the right place for feature requests like this?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66702
