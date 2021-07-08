From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools: Shared folders not working
Date: Thu, 08 Jul 2021 10:28:51 +0000
Message-ID: <46529.c876324542@nixpkgs.nixlore.dev>
In-Reply-To: <46529@nixpkgs.nixlore.dev>
References: <46529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46529#issuecomment-876324542
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how about adding these options to the vmware module:

```nix
 {
    sharedFolders = mkOption {
      type = types.bool;
      default = false;
      description = "Whether to mount shared folders.";
    };
    mountPoint = mkOption {
      type = types.str;
      default = "/mnt";
      description = "Mountpoint for shared folders.";
    };
  }
```

and then in the implementation:
```nix
{
    systemd.tmpfiles.rules = mkIf cfg.sharedFolders [
      "d '${cfg.mountPoint}' 0755 root root - -"
    ];
    fileSystems = mkIf cfg.sharedFolders [
      { "${cfg.mountPoint}" =  {
        device = ".host:/";
        # This doesn't work with the full path, so we rely on the systemPackage
        fsType = "fuse./run/current-system/sw/bin/vmhgfs-fuse";
        options = ["umask=22" "uid=1000" "gid=1000" "allow_other" "defaults" "auto_unmount"];
      }; }
   ];
}
```
