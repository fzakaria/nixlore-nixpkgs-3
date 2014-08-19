From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unit-script/bin/all-containers-start: line 5: /etc/containers/*.conf: No such file or directory
Date: Tue, 19 Aug 2014 06:21:17 +0000
Message-ID: <3666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3666
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't `nixos-rebuild` with nixpkgs HEAD:

```
updating GRUB 2 menu...
stopping the following units: cpufreq.service, local-fs.target, network-interfaces.target, redshift.service, remote-fs.target
NOT restarting the following units: display-manager.service
activating the configuration...
setting up /etc...
restarting the following units: polkit.service
starting the following units: cpufreq.service, default.target, getty.target, graphical.target, ip-up.target, local-fs.target, multi-user.target, network-interfaces.target, network-online.target, network.target, paths.target, redshift.service, remote-fs.target, slices.target, sockets.target, sound.target, swap.target, timers.target
warning: the following units failed: all-containers.service

● all-containers.service - All Containers
   Loaded: loaded (/nix/store/jvlmbbrmafa2lziw3mzxlprp6y0n0mpf-unit/all-containers.service)
   Active: failed (Result: exit-code) since Tue 2014-08-19 07:16:18 BST; 78ms ago
  Process: 31135 ExecStart=/nix/store/frxyaggh1nmzm3j8v4mnfmj0i0v0545p-unit-script/bin/all-containers-start (code=exited, status=1/FAILURE)
 Main PID: 31135 (code=exited, status=1/FAILURE)

Aug 19 07:16:18 lenalee systemd[1]: Starting All Containers...
Aug 19 07:16:18 lenalee systemd[1]: all-containers.service: main process exited, code=exited, status=1/FAILURE
Aug 19 07:16:18 lenalee systemd[1]: Failed to start All Containers.
Aug 19 07:16:18 lenalee systemd[1]: Unit all-containers.service entered failed state.
Aug 19 07:16:18 lenalee all-containers-start[31135]: /nix/store/frxyaggh1nmzm3j8v4mnfmj0i0v0545p-unit-script/bin/all-containers-start: line 5: /etc/containers/*.conf: No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3666
