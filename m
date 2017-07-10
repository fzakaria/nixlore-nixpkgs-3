From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use systemd automounts to support a client using NFS over wifi
Date: Mon, 10 Jul 2017 06:02:10 +0000
Message-ID: <27219.c314013320@nixpkgs.nixlore.dev>
In-Reply-To: <27219@nixpkgs.nixlore.dev>
References: <27219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27219#issuecomment-314013320
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd automount part is straight forward, but it still doesn't fix the issue with a hanging plasma session when the mount is gone. This is how I use it:

```nix
{
  fileSystems = {
    "/storage/media" = {
      device = "nas:/exports/media";
      fsType = "nfs";
      noCheck = true;
      options = [
        "proto=tcp"
        "soft"
        "nofail"
        "_netdev"
        "x-systemd.automount"
      ];
    };
  };
}
```
