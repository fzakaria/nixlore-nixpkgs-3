From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt59.qtwebengine: failing build on master/unstable
Date: Thu, 31 Oct 2019 20:07:22 +0000
Message-ID: <72384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72384
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `qt59.qtwebengine` build is currently failing on master.

```
applying patch /nix/store/v43m6ldid8561n9q5zxa5rw97jhb6d35-fix-build-with-pulseaudio-13.0.patch
patching file src/core/config/linux.pri
Hunk #1 FAILED at 162.
1 out of 1 hunk FAILED -- saving rejects to file src/core/config/linux.pri.rej
```

**To Reproduce**
1. `nix-build -I nixpkgs=channel=nixpkgs-unstable -A qt59.qtwebengine`

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.6, NixOS, 20.03pre198214.4cd2cb43fb3 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre198214.4cd2cb43fb3"`
 - channels(fabian): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

**Additional context**

The failing patch was added by #68735.

cc: @worldofpeace 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- qt59.qtwebengine
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72384
