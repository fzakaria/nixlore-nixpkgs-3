From: "scaredmushroom" <scaredmushroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud: rebuild does not change adminpass
Date: Sat, 04 Apr 2020 14:57:12 +0000
Message-ID: <84256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84256
X-GitHub-Login: scaredmushroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I rebuild the nextcloud service as a nix container with a new adminpass specified, it doesn't get changed in the nextcloud database. It was reproducible on 19.09 and 20.03.

**To Reproduce**
Steps to reproduce the behavior:
1. Enable the nextcloud option in configuration.nix as a containerd application and set adminpass = "10ffn4bdl8" ([example config for import](https://pastebin.com/raw/RDcx8c0i))
2. Rebuild
3. Verify that you can login on http://localhost with  admin and 10ffn4bdl8
4. Change adminpass to "otherpass313"
5. Rebuild
6. Try to login with the new password (it will not work, but the old one will)

**Expected behavior**
New admin password in nextcloud database after rebuild.

**Additional context**
I tried to use the adminpassFile and dbpassFile options but it didn't worked as expected in
nix container. After I specified adminpass and dbpass directly I noticed that I still can't login.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.24, NixOS, 20.03beta874.b0c285807d6 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03beta874.b0c285807d6"`
 - channels(cap): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84256
