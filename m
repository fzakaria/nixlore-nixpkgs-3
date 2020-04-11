From: "codygman" <codygman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell does not respect shell variables like NIX_PATH
Date: Sat, 11 Apr 2020 22:04:31 +0000
Message-ID: <85037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85037
X-GitHub-Login: codygman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Description/Reproduction/Expected Behavior**
A clear and concise description of what the bug is.

```shell
$ unset NIX_PATH
$ NIX_PATH=nixpkgs=channel:nixos-20.03 nix-shell -p --keep NIX_PATH --run "echo $NIX_PATH"
```

Workaround using export:

```shell
$ unset NIX_PATH
$ export NIX_PATH=nixpkgs=channel:nixos-20.03 
$ nix-shell --pure -p --keep NIX_PATH --run "echo $NIX_PATH"
nixpkgs=channel:nixos-20.03
```

I think nix should have the same behavior as sh where both of these work:

```shell
$ unset var
$ var=value sh -c 'echo "$var"'
value
$ unset var
$ export var=value
$ sh -c 'echo "$var"'
value
```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.24, NixOS, 20.09pre216896.0729b8c55e0 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(cody): `"home-manager, nixos-unstable-20.09pre216896.0729b8c55e0"`
 - channels(root): `"nixos-20.09pre216896.0729b8c55e0, nixos-unstable-20.09pre216896.0729b8c55e0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85037
