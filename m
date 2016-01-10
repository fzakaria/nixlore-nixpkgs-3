From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] Rework postfix module and package
Date: Sun, 10 Jan 2016 05:10:25 +0000
Message-ID: <12293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12293
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes are as follows:
- Data directory for Postfix is moved from `/var/postfix` to `/var/lib/postfix` -- _this is a breaking change_! I felt that the change is good enough and the module was being reworked anyway, but we may want to discuss this.
- `postfix30` package is now patched to not emit warnings that cannot be effectively fixed on NixOS (access rights in the Nix store)
- `postfix30` package now has support for optional building of various database drivers.
- `postfix` NixOS module is reworked so more options are not emitted when you want it, and users and groups are created only when their names are unchanged.
- Access rights setting script is redone so there are no warnings emitted from `postfix` daemon now. Hooray!
- New options `aliasFiles` and `mapFiles` are added for compiling alias and map files on service start. They are used for some files already.
- Some paths are fixed in the `postfix30` package.

And other ones, less interesting or things that I've forgotten.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12293
base-commit: d5c070283b4add1a38822177be9f39cf94082aa7
