From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MIME-type association: Calibre regularly makes itself the default application
Date: Sun, 19 Apr 2020 22:51:00 +0000
Message-ID: <85587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85587
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Since over a year, I regularly encountered that Calibre managed to make itself the default application for the document file types odt and pdf.
I am running KDE Plasma, and at least during a session setting the default application to another program via the "Open with" dialogue in Dolphin shows no effect, files are still opened with Calibre by default. Similarly, setting the default application via `xdg-mime` does not work:

```console
$ xdg-mime query default application/pdf
calibre-gui.desktop

$ xdg-mime default ~/.nix-profile/share/applications/okularApplication_pdf.desktop "application/pdf"

$ xdg-mime query default application/pdf                                                            
calibre-gui.desktop
```

Usually a `rm ~/.cache/ksycoca5_* -rf`, logging out and logging in again makes it possible to change the file type association, but sooner or later it gets set to Calibre again.
As this issue only appears each several months, I cannot fully remember the exact steps for fixing. Will update this issue once I've tried.

I cannot certainly say that this issue is related to Calibre, but associations with Calibre are the only ones I consistently bump into since at least a year.

**Screenshots**
![Screenshot_20200420_003342](https://user-images.githubusercontent.com/1479555/79701807-5cb58680-82a0-11ea-9212-2a04dc4260ca.png)

Even after trying to set Okular as the default, Calibre remains the first application in the Dolphin context menu.

**Notify maintainers**

Maybe the Calibre maintainers know whether this application does anything special? @domenkozar @pSub @AndersonTorres 
Otherwise this might be a XDG or Plasma problem.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.33, NixOS, 20.03beta1405.a17e021b948 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"home-manager, nixos-20.03beta1405.a17e021b948, nixos-unstable-20.09pre221706.b61999e4ad6"`
 - channels(user): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85587
