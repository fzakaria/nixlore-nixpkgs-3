From: "lewalkingdad" <lewalkingdad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install kexi
Date: Fri, 23 Nov 2018 04:57:00 +0000
Message-ID: <50938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50938
X-GitHub-Login: lewalkingdad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to install kexi on my system, but the installation fails:
```
-- Configuring done
CMake Error in src/plugins/maps/CMakeLists.txt:
  Imported target "Marble" includes non-existent path

    "/nix/store/bfkg044qszm46w633iwfihpak47zk71f-marble-18.08.0/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.
```

### Steps to reproduce
Run `nix-env -i kexi`



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results :

```
nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                                                                                                             ~
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/kic17fw8wil74k04kzh3dha43izrr9j3-bash-interactive-4.4-p23-dev
copying path '/nix/store/kic17fw8wil74k04kzh3dha43izrr9j3-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.81, NixOS, 18.09.1397.21517c60d94 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1397.21517c60d94"`
 - channels(damien): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50938
