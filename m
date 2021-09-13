From: "dbeckwith" <dbeckwith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't access shared folder in virtualbox appliance
Date: Mon, 13 Sep 2021 14:07:54 +0000
Message-ID: <15760.c918229462@nixpkgs.nixlore.dev>
In-Reply-To: <15760@nixpkgs.nixlore.dev>
References: <15760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15760#issuecomment-918229462
X-GitHub-Login: dbeckwith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing this with `21.05.3021.8b0b81dab17`. In my config I have:

```
  fileSystems."/host" = {
    fsType = "vboxsf";
    device = "host";
    options = [ "rw" ];
  };
```

This works fine and mounts the shared folder when I do `nixos-rebuild switch`, but after reboot it isn't mounted. It looks like the VBox integrations are successfully auto-mounting it under `/media/sf_host`. And I have no problem mounting it manually or doing it with `systemctl restart host.mount`. My `/etc/fstab` has the expected line:

```
host /host vboxsf rw 0 0
```

In the `journalctl` logs I see messages about `vbsvcAutoMountWorker` mounting `host` to `/media/sf_host`, then just after that `host.mount: Succeeded` and `The unit host.mount has successfully entered the 'dead' state.`. Looking back in the logs a bit, the message for `Mounted /host` and `A start job for unit host.mount has finished successfully.` shows about 2 seconds before. So it seems like it is getting mounted in the boot process, but maybe something is unmounting it? Anyone have any ideas?
