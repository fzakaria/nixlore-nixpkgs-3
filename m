From: "setzer22" <setzer22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unity-editor from unity3d cannot find libnss3.so
Date: Sun, 03 May 2020 09:04:43 +0000
Message-ID: <86639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86639
X-GitHub-Login: setzer22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I've tried installing unity3d, both from 20.03 and unstable channels, but in both cases running `unity-editor` fails with the following error: 

```
/nix/store/8wv3wak51bjb3bmws76jrnbxsmfl5hl0-unity-editor-2018.3.0xf2/opt/Unity/Editor/Unity: error while loading shared libraries: libnss3.so: cannot open shared object file: No such file or directory
```

**To Reproduce**
Steps to reproduce the behavior:
1. Add `unity3d` to system packages in `/etc/nixos/configuration.nix`
2. Run `nixos-rebuild switch`
3. In a terminal, run `unity-editor`

**Expected behavior**
The program should start

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.35, NixOS, 20.03.1619.ab3adfe1c76 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1619.ab3adfe1c76"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86639
