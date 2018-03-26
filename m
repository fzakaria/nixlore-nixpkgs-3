From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No documentation for `placeholder` requiring nix v2
Date: Mon, 26 Mar 2018 16:13:12 +0000
Message-ID: <37875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37875
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As noted other places, (#37863, #37693, #37779), nix v2 is now required.  However, how this was done is *not acceptable*.  I run nix-channel --update, and then can't install a package because of this.  I go "whoa, nixpkgs is broken, how did that make it through hydra?" and come here to see how many bugs have been filed about this.  Then I find that it's *by design*, and I now have to find one of the workarounds to upgrade nix when nix is broken. 

At the very least, there should be, as I vaguely recall in previous forced upgrades, a message explaining the situation and, ideally providing a workaround.  Users shouldn't have to come to github to find this out.

### Steps to reproduce

Use nix.  Upgrade.  Get frustrated.  File angry ticket.

Or, more precisely

```
edanaher@doyha:~$ nix-env --version
nix-env (Nix) 1.11.15
[ nix-channel --update as root in another shell ]
edanaher@doyha:~$ nix-env -i openvpn
error: undefined variable ‘placeholder’ at /nix/store/j8iww6hd3vdidmdf12bby6r84xfzqyxd-nixos-18.09pre133621.56fb68dcef4/nixos/pkgs/tools/misc/colord/default.nix:32:48
edanaher@doyha:~$ nix-env -i nix
error: undefined variable ‘placeholder’ at /nix/store/j8iww6hd3vdidmdf12bby6r84xfzqyxd-nixos-18.09pre133621.56fb68dcef4/nixos/pkgs/tools/misc/colord/default.nix:32:48
```

_editted to add line showing the upgrading nix also doesn't work_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37875
