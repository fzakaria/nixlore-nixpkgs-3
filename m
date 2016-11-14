From: "musteresel" <musteresel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: user not removed + home directory not created + NixOS confused
Date: Mon, 14 Nov 2016 08:35:38 +0000
Message-ID: <20406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20406
X-GitHub-Login: musteresel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Removing / renaming a user via `/etc/nixos/configuration.nix` does not remove the old user, does not create home directory for the new user (name) and leads to broken/confused NixOS system (no new users can be created).

Happened inside a chroot (`nixos-install --chroot`). Sorry for the rather "raw" report, I currently don't have that much spare time but wanted to record/report this. Also this is my (only) production system (being rebuild on new hardware after hard drive failure) thus I'm a bit limited with respect to tools atm.


### Steps to reproduce (or better: The story how it happened)

Add a user:

```
user.users = {
  foo = {
    isNormalUser = true;
    createHome = true;
    uid = 1000;
    extraGroups = ["wheel" "cdrom" "networkmanager" "scanner" "vboxusers"];
  };
};
```

Run `nixos-rebuild switch`. Oh, but `foo` is a terrible name (or a typo), so go back and change:

```
user.users = {
  bar = {
    isNormalUser = true;
    createHome = true;
    uid = 1000;
    extraGroups = ["wheel" "cdrom" "networkmanager" "scanner" "vboxusers"];
  };
};
```

Run `nixos-rebuild switch`. `ls /home` shows only `foo`. Short panic, go back and change:

```
user.users = {
  bar = {
    isNormalUser = true;
    createHome = true;
    uid = 1001; ### HERE is the change
    extraGroups = ["wheel" "cdrom" "networkmanager" "scanner" "vboxusers"];
  };
};
```

Run `nixos-rebuild switch`. Still no home directory for `bar`, looking into `/etc/passwd` now shows both a line for `foo` and `bar` (with the correct home directory paths set). Notice output from the *just finished* `nixos-rebuild` with a line:

```
Died at /nix/store/531giy6mqh207cadkffsi1z960l4jywz-update-users-groups.pl line 144.
```

Try to start all over:

```
user.users = {
};
```

Run `nixos-rebuild switch`. Same error message as above. No change in `/etc/passwd`. Add a completely different user:

```
user.users = {
  frob = {
    isNormalUser = true;
    createHome = true;
    uid = 2000;
    extraGroups = ["wheel" "cdrom" "networkmanager" "scanner" "vboxusers"];
  };
};
```

Run `nixos-rebuild switch`. Same error message as before. `/etc/passwd` **unchanged**, no line for `frob` but still for both `foo` and `bar`. `ls /home` still has only a directory for `foo`.

## Technical details

* System: `16.09.929.80cbb8a (Flounder)`
* Nix version: `nix-env (Nix) 1.11.4`
* Nixpkgs version: `"16.09.929.80cbb8a"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20406
