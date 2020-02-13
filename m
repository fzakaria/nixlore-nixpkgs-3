From: "Soundtoxin" <Soundtoxin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pcmanfm typing to search broken
Date: Thu, 13 Feb 2020 16:35:37 +0000
Message-ID: <80030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80030
X-GitHub-Login: Soundtoxin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When focused in your pcmanfm window, typing some letters should focus the best matching file and continue cycling through selections as you type. It does not work this way on NixOS. Each new keypress is treated like a new search, starting over what was typed. I also occasionally get graphical glitching when I type, in the form of flashes that I can't quite screenshot.

**To Reproduce**
Open up pcmanfm in a directory with multiple files and start typing one of their names.

**Expected behavior**
If I have files "dab", "dabber", and "dob", typing d should go to "dab" because it's first alphabetically, but then if I type an o it should go to "dob", or if I type "dabb" it should go to "dabber".

**Additional context**
I am running Sway on Wayland. This bug did not seem to exist on Guix System, however I believe it has been a problem the whole time I've ran NixOS the last few months.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.98, NixOS, 20.03pre212208.8130f3c1c2b (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03pre212208.8130f3c1c2b"`
 - channels(brad): `"home-manager, nixos-20.03pre199897.471869c9185"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

**Notify maintainers**

@ttuegel

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pcmanfm
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80030
