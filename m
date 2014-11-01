From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: allowUnfree in configuration.nix doesn't enable instantiating unfree packages
Date: Sat, 01 Nov 2014 16:17:51 +0000
Message-ID: <4766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4766
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've put allowUnfree in my system's configuration.nix when I was first installing:
```
{ config, pkgs, ... }:

{
  nixpkgs.config = {
    allowUnfree = true;
    # more stuff
  };

  # more stuff
}
```
And it seems like the setting is active:
```
$ nix-instantiate --eval -E '(import <nixos> {}).config.nixpkgs.config.allowUnfree'
true
```
But when trying to access an unfree package, I get told to use the setting which I already am:
```
$ nix-instantiate --eval -E '(import <nixpkgs> {}).pkgs.skype'                 
error: Package ‘skype-4.3.0.37’ in ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/applications/networking/instant-messengers/skype/default.nix:67’ has an unfree license, refusing to evaluate.
You can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this. If you use Nix standalone, you can add
  { allowUnfree = true; }
to ~/.nixpkgs/config.nix.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4766
