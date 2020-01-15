From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/onedrive: init
Date: Wed, 15 Jan 2020 07:59:41 +0000
Message-ID: <77734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77734
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Documentation

https://github.com/NixOS/nixpkgs/pull/77734#issuecomment-575874225

  ###  Ideal Todo but I fail:

* Use full path instead of just a dir name.
Currently this module allows using only a directory name inside ~/.config. Should actually allow full directory paths. I believe that using paths as instance name is not allowed by systemd.

* Use `$XDG_CONFIG_HOME` instead of `.config`. The author of the main package- onedrive, uses .config and not `$XDG_CONFIG_HOME` in `https://github.com/abraunegg/onedrive/blob/master/docs/USAGE.md`. I would prefer using XDG but would go with .config because that's what the author seemingly uses, not sure what he's doing in code

** User abraunegg comments that XDG_CONFIG_HOME isn't a safe value to use anyway.

### Todo that I wouldn't be able to spend time on...
* Automated testing. I've never written a test and don't have the time or motivation unfortunately.

### Manual testing steps:

1) Check out.
2) Inside `imports` section, add a line with absolute path to the file `onedrive.nix`
3) Add `services.onedrive.enable = true; services.onedrive.package= <SOME RECENT CHANNEL>.onedrive`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77734
base-commit: c8c93b62447c68acf88c46923980b89cd13c74c9
