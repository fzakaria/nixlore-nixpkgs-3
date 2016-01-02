From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: man: can't open the manpath configuration file /etc/man_db.conf
Date: Sat, 02 Jan 2016 17:35:03 +0000
Message-ID: <12097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12097
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on NixOS 15.09 and apparently managed to break `/etc/man_db.conf`:

```
$ man configuration.nix
man: can't open the manpath configuration file /etc/man_db.conf
$ ls -l /etc/man_db.conf
ls: cannot access /etc/man_db.conf: No such file or directory
```

Rebooting and/or nixos-rebuild doesn't fix it.

What gives? Can invoking "man" while running nixos-rebuild interfere with the build process and cause the result to partly fail but still be registered as successful? (I was running nixos-rebuild when I first noticed this error.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12097
