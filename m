From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.autoUpgrade causes high cpu and memory load
Date: Tue, 24 Jan 2023 18:28:07 +0000
Message-ID: <77971.c1402398503@nixpkgs.nixlore.dev>
In-Reply-To: <77971@nixpkgs.nixlore.dev>
References: <77971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77971#issuecomment-1402398503
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Did anyone try playing around with the `systemd.services.nixos-upgrade` service? I feel like using [this](https://unix.stackexchange.com/a/495013) as a starting place is going to yield results... but have not tried myself.
> 
> I added this to my configuration:
> 
> ```nix
>   systemd.services.nixos-upgrade.serviceConfig = {
>     # https://unix.stackexchange.com/questions/436791/limit-total-memory-usage-for-multiple-instances-of-systemd-service
>     # This doesn't prevent it from using swap
>     MemoryHigh = [ "500M" ];
>     MemoryMax = [ "2048M" ];
> 
>     # https://unix.stackexchange.com/questions/494843/how-to-limit-a-systemd-service-to-play-nice-with-the-cpu
>     CPUWeight = [ "20" ];
>     CPUQuota = [ "85%" ];
>     IOWeight = [ "20" ];
>   };
> ```
> 
> After a `nixos-rebuild` I can see the changes in the service `cat /etc/systemd/system/nixos-upgrade.service`. I'll report back on how well this works once I figure out a way to test that.
> 
> my autoUpgrade option is set like this rn:
> 
> ```nix
>   # Auto Upgrade
>   system.autoUpgrade = {
>     enable = true;
>     # dates = "22:14";
>     flake = "${location}#${host}"; # my flake online uri is for example github:yeshey/nixos-config#laptop
>     flags = [
>       "--upgrade" # upgrade NixOS to the latest version in your chosen channel
>       "--option fallback false" # fallback false should force it to use pre-built packages (https://github.com/NixOS/nixpkgs/issues/77971)
>       "--update-input nixos-hardware --update-input home-manager --update-input nixpkgs" # To update all the packages
>       # "--commit-lock-file" # commit the new lock file with git
>     ];
>     allowReboot = false; # set to false
>   };
> ```

 Ok, so, this made things better, and it seems to keep things responsive when performing an upgrade, but the option `"--option fallback false"` doesn't seem to be preventing it from building from source, so what ends up happening even in more powerful machines is it falls back to building from source when it doesn't find pre built binaries in https://cache.nixos.org, so it might decide to build whole applications or even kernels in the background, witch in most machines even without restricting memory and CPU would take a couple hours, so with these restrictions it ends up never finishing the job before a reboot in a normal "home desktop PC".
 I say it was building from source because I saw a bunch of building messages when checking the logs of nixos-upgrade with `journalctl -u nixos-upgrade.service`:

```bash
jan 17 04:40:05 nixos systemd[1]: Starting NixOS Upgrade...
jan 17 04:40:27 nixos nixos-upgrade-start[606306]: building Nix...
jan 17 04:40:37 nixos nixos-upgrade-start[606306]: building the system configuration...
jan 17 04:41:58 nixos nixos-upgrade-start[606375]: these 17 derivations will be built:
jan 17 04:41:58 nixos nixos-upgrade-start[606375]:   /nix/store/n078dxz6ckp8lyp3jj68x4596gmaswn1-webkitgtk-2.38.3+abi=4.0.drv
jan 17 04:41:58 nixos nixos-upgrade-start[606375]:   /nix/store/rqij6ljdhiswgvn55yq8mzwh8qx7dx6j-lutris-unwrapped-0.5.12.drv
jan 17 04:41:58 nixos nixos-upgrade-start[606375]:   /nix/store/va03sqh6qdxpid2za7rmqz52prx83j1n-lutris-usr-target.drv
jan 17 04:41:58 nixos nixos-upgrade-start[606375]:   /nix/store/cah8m7vxgv2pk2wndqz9kza0zq4np63v-lutris-fhs.drv
jan 17 04:41:58 nixos nixos-upgrade-start[606375]:   /nix/store/g59gnidyp6k7zqvpw6ijhmjq9mswaahg-lutris.drv
jan 17 04:41:58 nixos nixos-upgrade-start[606375]:   /nix/store/0ah63q5c6l6yl3g66p77ysfbmwin66j0-lutris.drv
jan 17 04:41:58 nixos nixos-upgrade-start[606375]:   /nix/store/mm4kpfppayhppkjh1hp7400vz2cl8rbd-system-path.drv
jan 17 04:41:58 nixos nixos-upgrade-start[606375]:   /nix/store/2pjsh66aj8wz3v84p17f0ma8md51kpr1-unit-systemd-fsck-.service.drv
jan 17 04:41:58 nixos nixos-upgrade-start[606375]:   /nix/store/az65bzh40855rbv127k5zfghv57mb80k-dbus-1.drv
jan 17 04:41:58 nixos nixos-upgrade-start[606375]:   /nix/store/ppmkj7vnq8ky3qhfwj7vdxvr375g26ri-unit-dbus.service.drv
jan 17 04:41:58 nixos nixos-upgrade-start[606375]:   /nix/store/4iq1blf8ys5ppj4v5y9180v92n4qibml-user-units.drv
jan 17 04:41:58 nixos nixos-upgrade-start[606375]:   /nix/store/6qxkz9v1vpnpxklfnkwbv7mpqqcx00s6-unit-dbus.service.drv
jan 17 04:41:58 nixos nixos-upgrade-start[606375]:   /nix/store/9wqahrglk2w9wv8nhlw5fr32h5j372pw-unit-polkit.service.drv
jan 17 04:41:58 nixos nixos-upgrade-start[606375]:   /nix/store/whmhsdz342rrq7lr46j1k0d4if3c1waz-unit-accounts-daemon.service.drv
jan 17 04:41:58 nixos nixos-upgrade-start[606375]:   /nix/store/ssmcwfvfaqp12flcpas70c6h52iqss33-system-units.drv
jan 17 04:41:58 nixos nixos-upgrade-start[606375]:   /nix/store/50mpy6p7qyvgws64m19y1c2chdvdab91-etc.drv
jan 17 04:41:58 nixos nixos-upgrade-start[606375]:   /nix/store/97gfry7ibqpnvhv3pphnlb7idsic3vzp-nixos-system-nixos-23.05pre442253.befc83905c9.drv
jan 17 04:41:59 nixos nixos-upgrade-start[606375]: waiting for lock on '/nix/store/0gva2jivdzqm734yzilxd404s80xhana-webkitgtk-2.38.3+abi=4.0-dev', '/nix/store/1jg7a7pnyvjigzmsk4p>
jan 17 13:06:31 nixos nixos-upgrade-start[606375]: waiting for lock on '/nix/store/kr1gs0dsqkj4971p09d4kwcrlqvm7azz-lutris-unwrapped-0.5.12-dist', '/nix/store/lampv20amrkyrkfs5ab>
jan 17 13:06:51 nixos nixos-upgrade-start[606375]: waiting for lock on '/nix/store/zpsgsw6i3qrlasms6wq9f7z8qykfdn83-lutris-usr-target'...
jan 17 13:06:56 nixos nixos-upgrade-start[606375]: waiting for lock on '/nix/store/pcxlill54hj77gjjmhla8im7ph1dbg1b-lutris-fhs'...
jan 17 13:07:11 nixos nixos-upgrade-start[606375]: building '/nix/store/mm4kpfppayhppkjh1hp7400vz2cl8rbd-system-path.drv'...
jan 17 13:07:59 nixos nixos-upgrade-start[606375]: building '/nix/store/az65bzh40855rbv127k5zfghv57mb80k-dbus-1.drv'...
jan 17 13:08:00 nixos nixos-upgrade-start[606375]: building '/nix/store/whmhsdz342rrq7lr46j1k0d4if3c1waz-unit-accounts-daemon.service.drv'...
jan 17 13:08:00 nixos nixos-upgrade-start[606375]: building '/nix/store/9wqahrglk2w9wv8nhlw5fr32h5j372pw-unit-polkit.service.drv'...
jan 17 13:08:00 nixos nixos-upgrade-start[606375]: building '/nix/store/2pjsh66aj8wz3v84p17f0ma8md51kpr1-unit-systemd-fsck-.service.drv'...
jan 17 13:08:01 nixos nixos-upgrade-start[606375]: building '/nix/store/6qxkz9v1vpnpxklfnkwbv7mpqqcx00s6-unit-dbus.service.drv'...
jan 17 13:08:01 nixos nixos-upgrade-start[606375]: building '/nix/store/ppmkj7vnq8ky3qhfwj7vdxvr375g26ri-unit-dbus.service.drv'...
jan 17 13:08:02 nixos nixos-upgrade-start[606375]: building '/nix/store/ssmcwfvfaqp12flcpas70c6h52iqss33-system-units.drv'...
jan 17 13:08:02 nixos nixos-upgrade-start[606375]: building '/nix/store/4iq1blf8ys5ppj4v5y9180v92n4qibml-user-units.drv'...
jan 17 13:08:04 nixos nixos-upgrade-start[606375]: building '/nix/store/50mpy6p7qyvgws64m19y1c2chdvdab91-etc.drv'...
```

So what we need is something that actually prevents it from building or upgrading a package if it isn't found in https://cache.nixos.org, the `--option fallback false` seems to have not done the trick, or I didn't apply it correctly
