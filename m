From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: some drivers have problems with llvm-3.7
Date: Fri, 11 Dec 2015 15:00:19 +0000
Message-ID: <11467.c163956998@nixpkgs.nixlore.dev>
In-Reply-To: <11467@nixpkgs.nixlore.dev>
References: <11467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11467#issuecomment-163956998
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I realized it's a problem when using the vboxvideo driver, with vesa everything seems ok:

```
services.xserver.videoDrivers = lib.mkOverride 40 [ "virtualbox" "vesa" ];
virtualisation.virtualbox.guest.enable = true;
```

Then `systemctl start virtualbox` hangs and cannot start cc @aszlig :

```
# systemctl list-jobs
virtualbox.service  start waiting
multi-user.service  start waiting
dev-vboxguest.device start running
```

On journal:

```
Job dev-vboxguest.device/start timed out.
```

Perhaps during the upgrade I had that llvm problem like it was using some old vbox driver but newer mesa maybe? Don't know. And at boot I just see a black screen because `virtualbox.service` hangs.

On a side note, I don't see anymore problems about umounting stuff from systemd.

EDIT: I still see an issue with systemd trying to umount `/run/user/1000` on reboot.
