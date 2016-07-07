From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker service not starting with ZFS storage driver.
Date: Thu, 07 Jul 2016 01:38:53 +0000
Message-ID: <10492.c230956095@nixpkgs.nixlore.dev>
In-Reply-To: <10492@nixpkgs.nixlore.dev>
References: <10492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10492#issuecomment-230956095
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Nekroze yes my docker dir is on ZFS, I mounted it like so

```
  fileSystems."/var/lib/docker" =
    { device = "storage/docker";
      fsType = "zfs";
    };
```

According to the [official docker documentation](https://docs.docker.com/engine/userguide/storagedriver/zfs-driver/): 

> The zfs storage driver is only supported on a Docker host where /var/lib/docker is mounted as a ZFS filesystem.

So I think that's correct, and again, it works if I restart the docker daemon after zfs has been mounted for example

```
zfs list                                                                                                                                                                              
NAME                                                                                   USED  AVAIL  REFER  MOUNTPOINT
storage                                                                               7.80T  2.74T  5.49T  legacy
storage/backups                                                                        762G  2.74T   762G  legacy
storage/docker                                                                        30.7G  2.74T  21.6G  legacy
storage/docker/0127854058f6da157290c0ad811f27545082bb40aaa89f4a9df99a1adb5a7e44        326K  2.74T   532M  legacy
storage/docker/03632c808280415eabc9b15e0397f44c18a722217a70b5d7de08b85903ca7686        179K  2.74T   666M  legacy
storage/docker/03d165235b2af0c0074576f3f8c672825374b61c11cf35a6d137ba14efb9f92f        383K  2.74T   172M  legacy
storage/docker/06bf1568a24c8c62d457ff53a72530a4a2f8ccc7753f487327f5133a0201e76a        128K  2.74T  5.84M  legacy
storage/docker/0aa10aa980b0d0f58185a8c9cfd5e536b03e3ff2ef1328b2d531776d8ffa900a        172M  2.74T   172M  legacy
storage/docker/0bd8f0fcfaacebca7ec4e999ea29f8d14e76d901ed78059a0b919dff7c9dfb01        172M  2.74T   172M  legacy
storage/docker/0e49963598bd3fef3ec5b2dce8e4e20c6a57cf0fb1008c497d1eb2141ee35b0a
```

Works as well. 

How can I avoid this issue?
