From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: K3b doesn't find libcdparanoia nor flac encoder
Date: Mon, 02 Apr 2018 10:38:40 +0000
Message-ID: <38325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38325
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If Flac is installed, K3b should provide Flac encoder as an external audio encoder. See: https://forums.linuxmint.com/viewtopic.php?t=214318

`flac` is indeed a propagated build input of `k3b`:
https://github.com/NixOS/nixpkgs/blob/0fadb81af44fe7f43581a276d2ca863bdb64dd67/pkgs/applications/kde/k3b.nix#L25

So I suppose in principle it should work. However, could it be that `QStandardPaths::findExecutable( "flac" )` doesn't find the executable properly on NixOS: https://github.com/KDE/k3b/blob/0f2a154df5bd44cd7d441dfb9ad8ef3dac145582/plugins/encoder/external/k3bexternalencodercommand.cpp#L56

Any ideas how to fix?

### Steps to reproduce

- Open K3b.
- Go to Settings -> Configure K3B -> Plugins
- Find K3B External Audio Encoder and click on the Configure icon
- There should be Flac option on the list, but the list is empty.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.29, NixOS, 18.09.git.7f291f8 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38325
