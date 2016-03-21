From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: How to use lib.optional keys with configuration.nix
Date: Mon, 21 Mar 2016 01:20:23 +0000
Message-ID: <14097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14097
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages like `postfix` and `dovecot` come with `withMySQL` and `withPgSQL` options. 

I was unable to find the corresponding documentation on how to set those through the `configuration.nix` file. What I ended up with was (which feels wrong though):

```
  nixpkgs.config.packageOverrides = pkgs: { postfix = pkgs.postfix.override { withPgSQL = true; }; };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14097
