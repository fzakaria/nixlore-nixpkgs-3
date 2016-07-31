From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SANE module should allow editing backend configs
Date: Sun, 31 Jul 2016 19:43:02 +0000
Message-ID: <17411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17411
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Some SANE backends require additional configuration, e.g. an address of a network scanner.

Currently I’m using my custom module — https://github.com/michalrus/dotfiles/commit/d943be3089aa436e07cea5f22d829402936a9229 — to configure Sane on various devices. Using it, you can do:

``` nix
{
  hardware.sane.extraConfig = {
    "some-backend" = ''
      # some lines that will be appended to
      # the `${config.hardware.sane.configDir}/some-backend.conf` file
    '';
  };
}
```
## Technical details
- System: 16.09pre85931.125ffff (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre85931.125ffff"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17411
