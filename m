From: "rileyinman" <rileyinman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No icons display in Inkscape, causes crash on opening dialogs
Date: Fri, 06 Sep 2019 05:25:50 +0000
Message-ID: <68185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68185
X-GitHub-Login: rileyinman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After installing inkscape either in the user or system profile, no icons are found. When opening dialogs such as "Fill and stroke" or "Layers" the program crashes. I've confirmed this on two of my machines.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p inkscape`
2. Run inkscape
3. Note that all icons display incorrectly
4. Navigate to Object -> Fill and Stroke
5. Observe crash

**Expected behavior**
Inkscape should have the full set of icons and dialogs should be accessible.

**Screenshots**
![2019-09-06-01:19:08](https://user-images.githubusercontent.com/37246692/64402905-7c1ade80-d044-11e9-92ea-cc76005bba79.png)

**Additional Context**

Console log
```
[~] inkscape
terminate called after throwing an instance of 'Gtk::IconThemeError'

Emergency save activated!
Emergency save completed. Inkscape will close now.
If you can reproduce this crash, please file a bug at www.inkscape.org
with a detailed description of the steps leading to the crash, so we can fix it.
zsh: abort      inkscape
```
**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.69, NixOS, 19.03.173408.bd6ba87381e (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173408.bd6ba87381e"`
 - channels(riley): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68185
