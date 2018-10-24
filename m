From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS(?) mounts on mountpoints with spaces in the name fail
Date: Wed, 24 Oct 2018 15:08:17 +0000
Message-ID: <49019.c432698461@nixpkgs.nixlore.dev>
In-Reply-To: <49019@nixpkgs.nixlore.dev>
References: <49019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49019#issuecomment-432698461
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it work if you use
```
fileSystems.mediaserver =
    { device = "stash/plex-media";
      fsType = "zfs";
      mountPoint = "/var/lib/plex/Plex Media Server";
    };
```
?
