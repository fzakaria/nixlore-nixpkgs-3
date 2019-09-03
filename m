From: "lutnos" <lutnos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot update to vault-1.2.2 on OSX
Date: Tue, 03 Sep 2019 08:56:12 +0000
Message-ID: <67995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67995
X-GitHub-Login: lutnos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After a channel update I now cannot update packages because vault cannot be updated to 1.2.2, I see a build error:

> go: git.apache.org/thrift.git@v0.12.0: unknown revision v0.12.0
> go: error loading module requirements
> builder for '/nix/store/x82vqflw6c75kcw73blp5pgdsfvn6cbv-vault-1.2.2-go-modules.drv' failed with exit code 1
> cannot build derivation '/nix/store/gaaq83isgdmm334g820nb6x58wjgd7cf-vault-1.2.2.drv': 1 dependencies couldn't be built

**To Reproduce**
Steps to reproduce the behavior:
1. nix-channel --update
2. nix-env -u


**Expected behavior**
Update vault to 1.2./2 and emacs to 26.3

**Screenshots**

**Additional context**

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

> Daves-MacBook-Pro:.nix dave$ nix run nixpkgs.nix-info -c nix-info -m
> [2 copied (0.0 MiB), 0.0 MiB DL]
>  - system: `"x86_64-darwin"`
>  - host os: `Darwin 18.7.0, macOS 10.14.6`
>  - multi-user?: `no`
>  - sandbox: `no`
>  - version: `nix-env (Nix) 2.2.2`
>  - channels(dave): `"nixpkgs-19.09pre191265.c4adeddb5f8"`
>  - nixpkgs: `/Users/dave/.nix-defexpr/channels/nixpkgs`
> 

Daves-MacBook-Pro:.nix dave$ 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67995
