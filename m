From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FUSE fs types don't work with systemd mount units
Date: Tue, 14 Feb 2023 02:24:08 +0000
Message-ID: <21748.c1429015039@nixpkgs.nixlore.dev>
In-Reply-To: <21748@nixpkgs.nixlore.dev>
References: <21748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21748#issuecomment-1429015039
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realize this is a closed thread, but for anyone finding it and trying to get a general fuse-based filesystem to work on nixos but running into path issues for the filesystem driver, here's a generic way I got it to work:

```
# for a fuse filesystem package `somefusefs`
  fileSystems."/mountpoint" = {
    device = "${pkgs.somefusefs}/bin/somefusefs#/thing/to/mount/using/fuse/impl";
    fsType = "fuse";
    # ...
  }
```

... that is, the fuse `TYPE#NAME` syntax mentioned in `mount.fuse(8)` can be used, where `TYPE` can be a full pathname to the fuse implementation.  I discovered that this would work when dredging through the `systemd` and `mount` implementations. (don't ask 😢 )

A real example:
```
  fileSystems."/mnt/s3backer" = {
    device = "${pkgs.s3backer}/bin/s3backer#my-s3-bucket/blocks";
    fsType = "fuse";
    noCheck = true;
    options = [
      "_netdev"
      "nofail" "rw" "noatime"
      "listBlocks"
      "blockCacheFile=/tmp/s3dev-blockcache" "blockCacheSize=50"
      "encrypt" "sse=AES256"
      "accessFile=${secrets.awscli-s3fs-pw.plain}"
      "blockHashPrefix"
      "blockSize=2M"
      "force"  # Force mounting regardless of already-mounted flag.
      "region=us-east-1"
      "size=1T"
      "storageClass=INTELLIGENT_TIERING"  # Make storage cheap!
    ];
  };

  fileSystems."/mnt/s3fs" = {
    device = "/mnt/s3backer/file";
    fsType = "btrfs";
    options = [
      "_netdev" "loop" "rw" "noatime" "nodiratime"
      "compress=zstd:3" "subvol=root"
      "nossd"
    ];
  };
```

Boom!  1TB networked drive with compressed btrfs filesystem via loopback to the s3 backed block device!  :)
