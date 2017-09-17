From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: automounter fails to mount NFS
Date: Sun, 17 Sep 2017 20:39:43 +0000
Message-ID: <29507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29507
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'd like to set up default automount's `-hosts` target in my `/net` directory. It sees remote host, shows all its mounts in `/net/xxx.xxx.xxx.xxx/`, but can't mount any of them. Turning on `services.autofs.debug` revealed that automount calls `mount -t nfs ...` and `mount` can't find `/sbin/mount.nfs` helper to do actual mount. It seems that for some reason it doesn't call `mount.nfs` from `nfs-utils` package as it should according to https://github.com/NixOS/nixpkgs/blob/17.03/pkgs/os-specific/linux/autofs/default.nix#L21

### Steps to reproduce

* Add to configure.nix:

```
  services.autofs = {
    enable = true;
    autoMaster = ''
        /net      -hosts -nolock --timeout=60
    '';
    debug = true;
  };
```
* Run `nixos-rebuild`
* Run `ls -l /net/yourserver/someshare` (assuming you have such shares in your network)

Expected:

* share is mounted, files are shown

Actual:

* directory is created, but share is not mounted

## Technical details

* System: `NixOS 17.03.1825.df7e518568 (Gorilla)`
* Nix version: `nix-env (Nix) 1.11.14`
* Nixpkgs version: `17.03.1825.df7e518568`
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29507
