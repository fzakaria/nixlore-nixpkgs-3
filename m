From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam does not run on 18.03 and unstable
Date: Fri, 16 Mar 2018 18:29:39 +0000
Message-ID: <37187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37187
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ steam
cp: cannot create regular file '/home/chris/.local/share/Steam/bootstrap.tar.xz': Permission denied
Running Steam on nixos 18.03pre131308.12a88b2c518 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
Pins potentially out-of-date, rebuilding...
mkdir: cannot create directory ‘/nix/store/8k63fwbsxagp0j6wp56didl838ikrsqi-steam-fhs/steamrt/pinned_libs_32’: Read-only file system
mkdir: cannot create directory ‘/nix/store/8k63fwbsxagp0j6wp56didl838ikrsqi-steam-fhs/steamrt/pinned_libs_64’: Read-only file system
```

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0, NixOS, 18.03pre131308.12a88b2c518 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-17.09pre107265.0afb6d789c"`
 - channels(chris): `"release-17.09-17.09, release-18.03-18.03pre131308.12a88b2c518, unstable, nixos-17.09-17.09.2281.b4a0c011e81"`
 - nixpkgs: `/home/chris/nix/path/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37187
