From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: several packages are brokten due to Qt
Date: Sun, 26 Jan 2020 11:06:14 +0000
Message-ID: <78527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78527
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
There are currently many broken packages, due to the Qt-plugin/wrapper-problem:

```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
```

This affects
- aqemu
- boomerang
- (snowman; fixed by #78382)
- ... and probably *every Qt-using package* which was not adapted to the last Qt-wrapper-change

Can't this be fixed for *all* packages? It does not make much sense to open an issue for every affected package...
(And can such changes in the future please NOT break lots of packages?)

**Metadata**
- system: `"x86_64-linux"`
- host os: `Linux 4.19.93, NixOS, 19.09....
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.3`
- channels(root): `"nixos-19.09.1907.63a3564987d"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78527
