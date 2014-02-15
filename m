From: "jameshfisher" <jameshfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The unique option `users.extraUsers.root.hashedPassword' is defined multiple times
Date: Sat, 15 Feb 2014 17:24:46 +0000
Message-ID: <1752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1752
X-GitHub-Login: jameshfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`man configuration.nix` tells me:

```
       users.extraUsers
           Additional user accounts to be created automatically by the system. This
           can also be used to set options for root.
```

So, I want to set my root password in this way. Here is an excerpt from my `configuration.nix`:

```
    users = {
      mutableUsers = false;

      extraUsers = {
        root = {
          hashedPassword = "...";
        };
```

But when I try to build:

```
    $ sudo nixos-rebuild switch
    building Nix...
    building the system configuration...
    error: user-thrown exception: The unique option `users.extraUsers.root.hashedPassword' is defined multiple times, in `/etc/nixos/configuration.nix' and `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/config/users-groups.nix'.
    (use `--show-trace' to show detailed location information)
```

It's not clear what NixOS wants: it says I can configure the root user like an ordinary user, then complains when I do.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1752
