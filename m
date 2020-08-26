From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teamviewer 13 doesn't accept connections on NixOS on 18.09 with KDE Plasma/sddm while logged in
Date: Wed, 26 Aug 2020 20:32:00 +0000
Message-ID: <51320.c681108260@nixpkgs.nixlore.dev>
In-Reply-To: <51320@nixpkgs.nixlore.dev>
References: <51320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51320#issuecomment-681108260
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum, I think I understood what happend in my case. Indeed, I just installed latest teamviewer from nixos unstable, and it was not able to get any ID. So I tried to kill all process with:

```
sudo pkill teamviewer*
sudo pkill Team*
```

and restart, still same issue. I then uninstalled teamviewer, and reinstalled the stable version (5.1)... and now it was broken! I then realized that there is a teamviewer service that was dead:

```
systemctl status teamviewerd.service 
● teamviewerd.service - TeamViewer remote control daemon
   Loaded: loaded (/nix/store/yb24vfhlksjigihk46w5qchqzivp58p7-unit-teamviewerd.service/teamviewerd.service; enabled; vendor preset: enabled)
   Active: inactive (dead) since Wed 2020-08-26 21:57:15 CEST; 5min ago
 Main PID: 4017 (code=exited, status=0/SUCCESS)
       IP: 832.3K in, 916.8K out
      CPU: 47.531s

août 25 09:28:10 bestos systemd[1]: Starting TeamViewer remote control daemon...
août 25 09:28:10 bestos systemd[1]: teamviewerd.service: Can't open PID file /run/teamviewerd.pid (yet?) after start: No such file or directory
août 25 09:28:10 bestos systemd[1]: Started TeamViewer remote control daemon.
août 26 21:57:15 bestos systemd[1]: teamviewerd.service: Succeeded.
août 26 21:57:15 bestos systemd[1]: teamviewerd.service: Consumed 47.531s CPU time, received 832.3K IP traffic, sent 916.8K IP traffic.
```

so I tried to restart that service, and I ran again the stable teamviewer:

```
$ sudo systemctl start teamviewerd.service 
$ sudo systemctl status teamviewerd.service 
● teamviewerd.service - TeamViewer remote control daemon
   Loaded: loaded (/nix/store/yb24vfhlksjigihk46w5qchqzivp58p7-unit-teamviewerd.service/teamviewerd.service; enabled; vendor preset: enabled)
   Active: active (running) since Wed 2020-08-26 22:09:36 CEST; 2s ago
  Process: 25468 ExecStartPre=/nix/store/h5v8dz4w0pd01sqll0sb6nf295661p15-unit-script-teamviewerd-pre-start (code=exited, status=0/SUCCESS)
  Process: 25470 ExecStart=/nix/store/g3w0kh288xpcznpqn23by06s2zvzrd9r-teamviewer-15.1.3937/bin/teamviewerd -d (code=exited, status=0/SUCCESS)
 Main PID: 25472 (.teamviewerd-wr)
       IP: 0B in, 0B out
    Tasks: 19 (limit: 4915)
   Memory: 3.8M
      CPU: 100ms
   CGroup: /system.slice/teamviewerd.service
           └─25472 /nix/store/g3w0kh288xpcznpqn23by06s2zvzrd9r-teamviewer-15.1.3937/bin/teamviewerd -d

août 26 22:09:36 bestos systemd[1]: Starting TeamViewer remote control daemon...
août 26 22:09:36 bestos systemd[1]: teamviewerd.service: Can't open PID file /run/teamviewerd.pid (yet?) after start: No such file or directory
août 26 22:09:36 bestos systemd[1]: Started TeamViewer remote control daemon.
```

and after a few seconds, teamviewer 5.1 connects!

Now, if I try to run teamviewer 15.5.6 (from unstable) when the service that targets teamviewer 15.1 is run (or if no service at all is run), I can't get any ID. But, if I kill the service and manually start the teamviewer daemon **as root** (if I don't run it as root, the daemon just stops directly, I don't know if it's normal or not), it works:

```
nix-env -iA nixos-unstable.teamviewer
sudo pkill teamviewer*
sudo pkill Team*
sudo teamviewerd -d
teamviewer
# It can connect!
```

So maybe my initial issue was that for some reasons the teamviewer daemon was not started, no idea why (maybe I killed it, or maybe it's not started during the first install?).

But there is still one issue: when we install teamviewer directly as a normal user with `nix-env -iA nixpkgs.teamviewer` and run `teamviewer`, I don't think it starts any daemon, so it means that the user need to manually run it with `sudo teamviewerd -d` (by the way, does anyone knows why on ubuntu/... you don't need to type the root password when starting teamviewer?). Maybe we should put in the wrapper a line that checks if the daemon for the current teamviewer version is started, and if not start it?

-- EDIT --
At least, I just realized that it's documented in the [wiki](https://nixos.wiki/wiki/Teamviewer) that `nix-env` won't provide a working teamviewer. Maybe it could be a good idea to fix it?
