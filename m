From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [20.03] KSystemLog crashes when launched from menu
Date: Fri, 21 Feb 2020 10:27:05 +0000
Message-ID: <80711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80711
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When launching `KSystemLog` on `plasma5`, it crashes if launched from menu. It works well when launched from terminal session. 

**To Reproduce**
Steps to reproduce the behavior:
1. Install `plasma5` and `KSystemLog`
2. Launch `KSystemLog`

**Expected behavior**

The program should open.

**Additional context**

Launching a `journalctl -f` while launching it shows the following line :

```
févr. 21 11:25:51 ely-lenovo xsession[1187]: qt.qpa.xcb: QXcbConnection: XCB error: 3 (BadWindow), sequence: 10385, resource id: 50331816, major code: 18 (ChangeProperty), minor code: 0
```

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.2, NixOS, 20.03beta-475.71be729a58e (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03beta-475.71be729a58e"`
 - channels(ely): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:

@ttuegel @worldofpeace

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80711
