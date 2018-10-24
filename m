From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZFS(?) mounts on mountpoints with spaces in the name fail
Date: Wed, 24 Oct 2018 14:26:50 +0000
Message-ID: <49019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49019
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Consider a hardware-configuration.nix containing this:
```
  fileSystems."/var/lib/plex/Plex Media Server" =
    { device = "stash/plex-media";
      fsType = "zfs";
    };
```

This fails to mount, apparently due to the spaces in the filename. I'm not sure if the problem might be in the ZFS-specific scripts, though my intuition says no; the systemd unit names are wrong.

Relevant log output:
```
Oct 23 15:47:21 tsugumi systemd[1]: Mounting /var/lib/plex/Plex...
Oct 23 15:47:21 tsugumi systemd[1]: Starting Import ZFS pool "stash"...
Oct 23 15:47:21 tsugumi systemd[1]: Started Create list of required static device nodes for the current kernel.
Oct 23 15:47:21 tsugumi mount[127144]: mount: /var/lib/plex/Plex: unknown filesystem type 'Media'.
Oct 23 15:47:21 tsugumi systemd[1]: var-lib-plex-Plex.mount: Mount process exited, code=exited status=32
Oct 23 15:47:21 tsugumi systemd[1]: var-lib-plex-Plex.mount: Failed with result 'exit-code'.
Oct 23 15:47:21 tsugumi mount[127138]: filesystem 'stash/home/svein/Anime' cannot be mounted, unable to open the dataset
Oct 23 15:47:21 tsugumi systemd[1]: Failed to mount /var/lib/plex/Plex.
Oct 23 15:47:21 tsugumi systemd[1]: Dependency failed for Local File Systems.
Oct 23 15:47:21 tsugumi systemd[1]: local-fs.target: Job local-fs.target/start failed with result 'dependency'.
```

## Technical details

```
svein@tsugumi> nix-shell -p nix-info --run 'nix-info -m'                                               ~
these paths will be fetched (0.06 MiB download, 0.31 MiB unpacked):
  /nix/store/glnk048cqva0ig8yrjfw140z2r2v18b4-stdenv-linux
  /nix/store/kmahgaxz39r6zdq9p3jhc67gyqr7kxkk-bash-interactive-4.4-p23-dev
copying path '/nix/store/kmahgaxz39r6zdq9p3jhc67gyqr7kxkk-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/glnk048cqva0ig8yrjfw140z2r2v18b4-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 19.03pre-git (Koi)`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre155751.45a419ab5a2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49019
