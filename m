From: "warmdarksea" <warmdarksea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvmPackages.compiler-rt does not compile on i686
Date: Mon, 20 Apr 2020 15:18:03 +0000
Message-ID: <85622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85622
X-GitHub-Login: warmdarksea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**To Reproduce**
[compiler-rt.log](https://github.com/NixOS/nixpkgs/files/4504376/compiler-rt.log)

**Additional context**
I am building the package on an x86_64 machine via distributed build, if that makes any difference. I have also tried to build with llvmPackages_8 through 10 and I got the same result.

**Notify maintainers**
@lovek323 @dtzWill @7c6f434c 

**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"i686-linux"`
 - host os: `Linux 5.6.4, NixOS, 20.09pre221706.b61999e4ad6 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.09pre221706.b61999e4ad6"`
 - channels(user): `"unstable-20.09pre221814.10100a97c89"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- llvmPackages.compiler-rt
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85622
