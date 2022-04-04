From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild ignores --no-build-output
Date: Mon, 04 Apr 2022 17:49:32 +0000
Message-ID: <12990.c1087842192@nixpkgs.nixlore.dev>
In-Reply-To: <12990@nixpkgs.nixlore.dev>
References: <12990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12990#issuecomment-1087842192
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixos-rebuild` doesn’t have a `--no-build-output` switch, because it kind of doesn’t make sense (it never creates a symlink to the created store paths).

@Profpatsch Unless there has been a regression in the mean time this hasn't been my experience with `nixos-rebuild test` at least:

```shell
$ ls result -l
ls: cannot access 'result': No such file or directory

$ sudo nixos-rebuild test --flake .#nixos
building the system configuration...

$ ls result -l
lrwxrwxrwx 1 root root 90 Apr  4 17:36 result -> /nix/store/rgxhfwj0skdv5h3frra8c494464hfgz3-nixos-system-nixos-22.05.20220320.9bc841f
```

Looks like nowadays it rejects `--no-build-output` outright

```shell
$ nixos-rebuild test --flake .#nixos --no-build-output
building the system configuration...
error: unrecognised flag '--no-build-output'
Try 'nix --help' for more information.
```
