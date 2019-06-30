From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam + Bumblebee?
Date: Sun, 30 Jun 2019 06:23:41 +0000
Message-ID: <63940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63940
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Seems to be different to #32550

Game fails to start with error
```
X Error of failed request:  BadValue (integer parameter out of range for operation)
  Major opcode of failed request:  151 (GLX)
  Minor opcode of failed request:  24 (X_GLXCreateNewContext)
  Value in failed request:  0x0
  Serial number of failed request:  22
  Current serial number in output stream:  23
```

### Steps to reproduce

1.
```nix
hardware.bumblebee.enable = true;
environment.systemPackages = with pkgs; [ steam ];
environment.variables = {
  # to fix "X Error of failed request: BadMatch (invalid parameter attributes)"
  __GLVND_DISALLOW_PATCHING = "1";
};
```
2. Start Steam from console

3. Set launch options of the game to `primusrun %command%` https://support.steampowered.com/kb_article.php?ref=6316-GJKC-7437

4. Run the game

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.55, NixOS, 19.09.git.20b993e (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(gnidorah): `""`
 - channels(root): `"nixos-19.09pre172038.5d3fd3674a6"`
 - nixpkgs: `/home/gnidorah/tmp/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63940
