From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xfce suspend hibernate gone
Date: Sat, 07 Sep 2013 17:57:57 +0000
Message-ID: <940.c24006279@nixpkgs.nixlore.dev>
In-Reply-To: <940@nixpkgs.nixlore.dev>
References: <940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/940#issuecomment-24006279
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha. That's probably because upowerd is failed to start. I have the following

```
[root@greyblade /home/grwlf ]# systemctl status upower
upower.service - Power Management Daemon
   Loaded: loaded (/nix/store/xzqqy6g2lwhpcjfkgrcwasx24ib1673n-unit/upower.service)
   Active: failed (Result: signal) since Сб 2013-09-07 17:54:41 Etc; 3s ago
  Process: 3943 ExecStart=upowerd (code=killed, signal=ABRT)

сен 07 17:54:41 greyblade systemd[1]: Started Power Management Daemon.
сен 07 17:54:41 greyblade upowerd[3943]: (upowerd:3943): UPower-Linux-WARNING **: energy_full (5.440000) is greater than energy_full_design (0.001000)
сен 07 17:54:41 greyblade systemd[1]: upower.service: main process exited, code=killed, status=6/ABRT
сен 07 17:54:41 greyblade systemd[1]: Unit upower.service entered failed state.
```
