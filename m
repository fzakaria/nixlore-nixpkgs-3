From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add documentation for xorg override behavior
Date: Tue, 15 Mar 2016 22:03:17 +0000
Message-ID: <13946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13946
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` nix
{
  nixpkgs.config = {
    packageOverrides = pkgs: {
      inherit (pkgs) xorg;
    };
  };
}
```

Adding this snippet to my NixOS `configuration.nix` causes everything that depends on xorg libs to be rebuilt. I would appreciate a mention of this in the docs since it severely slows down `nixos-rebuild` if the user has GUI apps in their systemPackages. It would also be cool to get an explanation of why it causes a rebuild.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13946
