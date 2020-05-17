From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] nixos/open-with: init
Date: Sun, 17 May 2020 16:39:03 +0000
Message-ID: <88025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88025
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Some discussion here- https://discourse.nixos.org/t/configure-how-xdg-open-opens-html-files/6419/22 

On my computer currently- these are the liens in `mimeinfo.cache`

```
application/pdf=inkscape.desktop;org.gnome.Evince.desktop;pqiv.desktop;texworks.desktop;
inode/directory=code.desktop;pcmanfm.desktop;ranger.desktop;spacefm-find.desktop;spacefm-folder-handler.desktop;spacefm.desktop;vifm.desktop;
video/mp4=pqiv.desktop;vlc.desktop;
```
meaning that pdf is (not) opened in Inkscape, directory is (at a leisurely pace) opened in Visual Studio Code and `mp4` (barely) opens in pqiv.

At this point one would refer to Arch wiki to figure out how to override these settings manually. However, two of the probably most popular programs around this- `xdg-open` and `mimeopen` do not concur on how to do so. It appears that they read different files. The obvious solution would be to link to another but that doesn't work because, in my recollection one of those files is such that it is deleted and recreated upon every edit. 

So it seems that the only sane solution is to override the global (computer-wide) defaults because everybody seems to respect that at least. 

This code adds an option `programs.defaults.defaults` to achieve that. 

**This is a work in progress and this doesn't actually work** but I think I've done the hard part of actual logic, what I haven't managed is the final part of were to read mimeinfo.cache from

###### Things done
**Not application because this doesn't work, I'm seeking help here** Will update.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88025
base-commit: 28c2c0156da98dbe553490f904da92ed436df134
