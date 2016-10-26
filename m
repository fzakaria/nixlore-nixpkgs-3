From: "yuchangyuan" <yuchangyuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ${pkg_install_dir}/share/pkgconfig does not in PKG_CONFIG_PATH
Date: Wed, 26 Oct 2016 12:13:43 +0000
Message-ID: <19886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19886
X-GitHub-Login: yuchangyuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Some package like "eigen" can not find by pkg-config, because "*.pc" is not install inside `${pkg_install_dir}/lib/pkgconfig`, but `${pkg_install_dir}/share/pkgconfig`
### Steps to reproduce

Add eigen to environment.systemPackages, then try command `pkg-config --cflags eigen3`. The command fail to give a result.
## Technical details

Add below lines to NixOS config will fix the problem:

```
  environment.pathsToLink = [
    "/share/pkgconfig"
  ];

  environment.profileRelativeEnvVars = {
    PKG_CONFIG_PATH = [ "/share/pkgconfig" ];
  };
```
- System: 16.09.773.b8ede35 (Flounder)
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: 16.09.773.b8ede35

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19886
