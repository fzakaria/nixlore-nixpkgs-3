From: "jinwoo" <jinwoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: macvim fails to install
Date: Sat, 16 Nov 2019 18:51:20 +0000
Message-ID: <73514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73514
X-GitHub-Login: jinwoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The latest macvim fails to install with a build error like below

```
...
error: install_name_tool: changing install names or rpaths can't be redone for: /nix/store/r5iba8lnnwiyrvlgp5076a4898i7aryi-macvim-8.1.2234/Applications/MacVim.app/Contents/MacOS/Vim (for architecture x86_64) because larger updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)
builder for '/nix/store/rbrryamfcww2bsgr594mv90qrhwcrmrm-macvim-8.1.2234.drv' failed with exit code 1
error: build of '/nix/store/rbrryamfcww2bsgr594mv90qrhwcrmrm-macvim-8.1.2234.drv' failed
```

I think this change is the cause: https://github.com/NixOS/nixpkgs/commit/647ee3c2f0d6fea832f5e048beb652dafefc4117#diff-588d7d555a8662462d46ffa6d34133af

The previous version builds fine.

**To Reproduce**
1. Update the channel to the latest one.
2. Install or update macvim: `nix-env -i macvim` or `nix-env -u macvim`
3. You will see the error
4. Roll back to the previous generation: `nix-env --rollback`
5. `nix-env -i macvim` works fine

**Expected behavior**
Should install/update fine.

**Screenshots**
N/A

**Additional context**

macOS 10.14.6 (18G87)

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

```
[2 copied (0.0 MiB), 0.0 MiB DL]
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(jinwoo): `"nixpkgs-20.03pre201329.f1682a7f126"`
 - nixpkgs: `/Users/jinwoo/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73514
