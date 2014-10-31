From: "kosmikus" <kosmikus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mutableUsers regression
Date: Fri, 31 Oct 2014 09:52:08 +0000
Message-ID: <4747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4747
X-GitHub-Login: kosmikus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `mutableUsers` causes a serious security issue.

The documentation claims that `mutableUsers = true` is the default and behaves as NixOS did previously, but that doesn't seem to be true.

I have users declared in `/etc/nixos/configuration.nix` as follows:
```
users.extraUsers."someone" =
  { createHome = true;
    description = "Someone";
    extraGroups = [ "wheel" "users" ];
    group = "someone";
    home = "/home/someone";
    password = "something";
    useDefaultShell = true;
    uid = 1111;
  };
```
This is how I always create new users on my systems. I declare them, but then let users change their initial password to something more secure. Now it seems that even with `mutableUsers = true`, the passwords of every user of the system are reset to the contents of `password`.

This appears to be in violation of the documentation, which says:

> `users.extraUsers.<name?>.password`
>     Specifies the (clear text) password for the user. Warning: do not set confidential information here because it is world-readable in the Nix store. This option should only be used for public accounts. The options `hashedPassword`, `password` and `passwordFile` controls what password is set for the user.  `hashedPassword` overrides both `password` and `passwordFile`.  `password` overrides `passwordFile`. If none of these three options are set, no password is assigned to the user, and the user will not be able to do password logins. **If the option `users.mutableUsers` is `true`, the password defined in one of the three options will only be set when the user is created for the first time**. After that, you are free to change the password with the ordinary user management commands. If `users.mutableUsers` is `false`, you cannot change user passwords, they will always be set according to the password options.

This is very dangerous, because it is a change in behaviour, and it may cause passwords to be reset to unsecure default values without warning.

/cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4747
