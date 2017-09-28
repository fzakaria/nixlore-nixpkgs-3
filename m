From: "TheNeikos" <TheNeikos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fish has 'hostname' as an undeclared runtime dependency
Date: Thu, 28 Sep 2017 18:03:35 +0000
Message-ID: <29905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29905
X-GitHub-Login: TheNeikos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After switching my default shell to fish the system becomes unusable until a rollback.
And by unusable I mean that the whole env is broken, and no other program can be started.

![](https://i.imgur.com/2ILMDTD.png)

However, hostname __is__ installed.

```shell
[neikos@nixos:~]$ hostname
nixos
```

### Steps to reproduce

I have added the `shell` value to my user object pointing to `pkgs.fish`.

## Technical details

* System: 17.03.1861.ad6265dbfa (Gorilla)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: "17.03.1861.ad6265dbfa"
* Sandboxing enabled: false



CC: @matthiasbeyer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29905
