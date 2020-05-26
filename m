From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libgme references gcc-unwrapped
Date: Tue, 26 May 2020 15:57:23 +0000
Message-ID: <88953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88953
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`libgme` references `gcc-unwrapped`. I can't figure out yet why.

**To Reproduce**

```
nix why-depends nixpkgs.libgme nixpkgs.gcc-unwrapped
```

**Expected behavior**

No gcc reference.

**Additional context**

`libgme` is a dependency of `gst-plugins-bad` which is a common dependency for many applications.

**Notify maintainers**

@lheckemann 

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.13, NixOS, 20.09pre226148.0f5ce2fac0c (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.09pre226148.0f5ce2fac0c"`
 - channels(doron): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: libgme
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88953
