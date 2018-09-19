From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: running AppImage files isn't working
Date: Wed, 19 Sep 2018 15:54:37 +0000
Message-ID: <46900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46900
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I tried running an [AppImage](https://appimage.org/) file using [`appimage-run`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/package-management/appimage-run/default.nix), but was met with an error. After posting this at my config repo at https://github.com/tycho01/nix-config/issues/35#issuecomment-422048579, @BenBals reported running into an identical error using a different AppImage.

### Steps to reproduce

```bash
$ appimage-run /drogon/dl/etcher-electron-1.4.4-x86_64.AppImage
/nix/store/01l9kmlwylfachsqavwln9wpzczx9pq5-appimage-exec: line 19: cd: /home/tycho/.cache/appimage-run/8ff36aec4053bad0c80186d87571dc6eac8ad0263d54befb3a5d5c0fa71297c3//squashfs-root: No such file or directory
/nix/store/01l9kmlwylfachsqavwln9wpzczx9pq5-appimage-exec: line 27: /home/tycho/.cache/appimage-run/8ff36aec4053bad0c80186d87571dc6eac8ad0263d54befb3a5d5c0fa71297c3/AppRun: No such file or directory
```

## Technical details

- [ ] Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46900
