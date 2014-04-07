From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos: robustness of device mounts
Date: Mon, 07 Apr 2014 13:42:50 +0000
Message-ID: <1858.c39730625@nixpkgs.nixlore.dev>
In-Reply-To: <1858@nixpkgs.nixlore.dev>
References: <1858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1858#issuecomment-39730625
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An explanation of what is happening:
- Systemd tries to run `systemd-fsck@dev-sda10.service`, which has a dependency on `dev-sda10.device`.
- However `dev-sda10.device` never appears, so eventually (after 90 seconds, IIRC) it times out and `systemd-fsck@dev-sda10.service` fails.
- Systemd then starts emergency.target in isolation, meaning that all units that are not a dependency of emergency.target are stopped. So units that may have been started already (like dhcpcd.service) will now be stopped.
- Exiting the emergency shell, so unless you fixed /dev/sda10 or ran nixos-rebuild to fix the configuration, the whole thing will happen all over again. Also, most units have an implicit "conflicts" dependency on emergency.target, so for instance starting dhcpcd.service will cancel the emergency target and start default.target.

So this is mostly "works as designed" (by the systemd folks, that is).

Anyway, this is why you should always use /dev/disk/by-uuid or /dev/disk-by-label.

AFAIK, nixos-generate-config respects whatever path you used to mount the device. E.g. I get:

```
  fileSystems."/" =
    { device = "/dev/disk/by-label/nixos";
    ...
```

@shlevy I don't really understand your question. On NixOS you don't define mount units or /etc/fstab, you set the fileSystems option (from which we generate an /etc/fstab, incidentally).
