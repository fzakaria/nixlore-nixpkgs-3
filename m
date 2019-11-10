From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gvim crashes with Got X error "BadMatch (invalid parameter attributes)"
Date: Sun, 10 Nov 2019 19:34:53 +0000
Message-ID: <73174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73174
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gvim crashes with the following output:

```
BadMatch (invalid parameter attributes)
Vim: Got X error
Vim: preserving files...
Vim: Finished.
```

This happens frequently, and seems to be related to when I switch desktops, but I cannot reliably reproduce it. This behavior regressed when I updated from XFCE 4.12 to XFCE 4.14.

I will update this bug report with more reproducing steps if and when I figure out how to reproduce it reliably. This regression has persisted through several months of unstable updates, and is highly disruptive to my productivity.


**To Reproduce**
1. Start a gvim instance
2. Switch desktops and do an unknown thing that causes the problem
3. Switch desktops back to the gvim instance and notice that it has crashed

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.8, NixOS, 20.03pre199897.471869c9185 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre199897.471869c9185"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73174
