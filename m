From: "kototama" <kototama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Container does not start after switching to 16.03
Date: Fri, 01 Apr 2016 23:10:36 +0000
Message-ID: <14381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14381
X-GitHub-Login: kototama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After switching to 16.03 and creating this new declarative container:
```

containers.safeff =
  { 
    autoStart = true;
    privateNetwork = true;
    hostAddress = "192.168.100.10";
    localAddress = "192.168.100.11";

    config =
      { config, pkgs, ... }:
      { environment.systemPackages = with pkgs; [
                firefox
            ];

        users.extraUsers.ffuser = {
            isNormalUser = true;
            uid = 2000;
            extraGroups = [];
            password = "ffpassword";
            };

      };
  };
```
I get this error when executing `nixos-rebuild switch`:
```
warning: the following units failed: all-containers.service

● all-containers.service - All Containers
   Loaded: loaded (/nix/store/ywpb4js4yvf6d8bs0q7aj6hj97h42fav-unit-all-containers.service/all-containers.service; bad; vendor preset: enabled)
   Active: failed (Result: exit-code) since Sat 2016-04-02 01:01:45 CEST; 75ms ago
  Process: 24529 ExecStart=/nix/store/092ng4r1h4dxd74n4ml1a4917dsg25gg-unit-script/bin/all-containers-start (code=exited, status=1/FAILURE)
 Main PID: 24529 (code=exited, status=1/FAILURE)

Apr 02 01:00:14 nixos systemd[1]: Starting All Containers...
Apr 02 01:01:45 nixos all-containers-start[24529]: Job for container@safeff.service failed because a fatal signal was delivered to the control process. See "systemctl status container@safeff.service" and "journalctl -xe" for details.
Apr 02 01:01:45 nixos systemd[1]: all-containers.service: Main process exited, code=exited, status=1/FAILURE
Apr 02 01:01:45 nixos systemd[1]: Failed to start All Containers.
Apr 02 01:01:45 nixos systemd[1]: all-containers.service: Unit entered failed state.
Apr 02 01:01:45 nixos systemd[1]: all-containers.service: Failed with result 'exit-code'.
warning: error(s) occurred while switching to the new configuration
`
```
Also see these outputs:
```
[root@nixos:~]# systemctl status container@safeff.service
● container@safeff.service - Container 'safeff'
   Loaded: loaded (/nix/store/hvfnafc0hk629azq7a0r8fqggv2waris-unit-container-.service/container@.service; bad; vendor preset: enabled
   Active: inactive (dead)

Apr 02 01:01:46 nixos systemd[1]: container@safeff.service: Main process exited, code=exited, status=1/FAILURE
Apr 02 01:01:46 nixos container safeff[25243]: cat: /run/containers/safeff.pid: No such file or directory
Apr 02 01:01:46 nixos systemd[1]: container@safeff.service: Control process exited, code=exited status=1
Apr 02 01:01:46 nixos systemd[1]: Failed to start Container 'safeff'.
Apr 02 01:01:46 nixos systemd[1]: container@safeff.service: Unit entered failed state.
Apr 02 01:01:46 nixos systemd[1]: container@safeff.service: Failed with result 'exit-code'.
Apr 02 01:01:46 nixos systemd[1]: container@safeff.service: Service hold-off time over, scheduling restart.
Apr 02 01:01:46 nixos systemd[1]: Stopped Container 'safeff'.
Apr 02 01:01:46 nixos systemd[1]: container@safeff.service: Start request repeated too quickly.
Apr 02 01:01:46 nixos systemd[1]: Failed to start Container 'safeff'.

```
and
```
Apr 02 01:01:46 nixos systemd[1]: Stopped Container 'safeff'.
Apr 02 01:01:46 nixos systemd[1]: Starting Container 'safeff'...
Apr 02 01:01:46 nixos systemd[1]: Requested transaction contradicts existing jobs: Transaction is destructive.
Apr 02 01:01:46 nixos systemd-machined[579]: Failed to stop machine scope: Transaction is destructive.
Apr 02 01:01:46 nixos container safeff[25232]: Spawning container safeff on /var/lib/containers/safeff.
Apr 02 01:01:46 nixos container safeff[25232]: Press ^] three times within 1s to kill container.
Apr 02 01:01:46 nixos container safeff[25232]: /etc/localtime does not point into /usr/share/zoneinfo/, not updating container timezon
Apr 02 01:01:46 nixos audit: NETFILTER_CFG table=filter family=2 entries=0
Apr 02 01:01:46 nixos audit: NETFILTER_CFG table=filter family=10 entries=0
Apr 02 01:01:46 nixos audit: NETFILTER_CFG table=raw family=2 entries=0
Apr 02 01:01:46 nixos audit: NETFILTER_CFG table=raw family=10 entries=0
Apr 02 01:01:46 nixos audit[25239]: SYSCALL arch=40000003 syscall=120 success=yes exit=25241 a0=6c020011 a1=0 a2=6 a3=0 items=0 ppid=2
Apr 02 01:01:46 nixos audit: PROCTITLE proctitle=2F6E69782F73746F72652F797977313133666369626B6764386A727A3333377676347A30617676796C6B6
Apr 02 01:01:46 nixos NetworkManager[560]: <warn>  (ve-safeff): failed to find device 27 've-safeff' with udev
Apr 02 01:01:46 nixos container safeff[25232]: Failed to register machine: Machine 'safeff' already exists

02 01:01:46 nixos systemd[1]: container@safeff.service: Main process exited, code=exited, status=1/FAILURE
Apr 02 01:01:46 nixos NetworkManager[560]: <warn>  (ve-safeff): failed to disable userspace IPv6LL address handling
Apr 02 01:01:46 nixos container safeff[25243]: cat: /run/containers/safeff.pid: No such file or directory
Apr 02 01:01:46 nixos audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=container@safeff comm="systemd" exe
Apr 02 01:01:46 nixos systemd[1]: container@safeff.service: Control process exited, code=exited status=1
Apr 02 01:01:46 nixos systemd[1]: Failed to start Container 'safeff'.
Apr 02 01:01:46 nixos systemd[1]: container@safeff.service: Unit entered failed state.
Apr 02 01:01:46 nixos systemd[1]: container@safeff.service: Failed with result 'exit-code'.
Apr 02 01:01:46 nixos audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=container@safeff comm="systemd" exe
Apr 02 01:01:46 nixos audit[1]: SERVICE_STOP pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=container@safeff comm="systemd" exe=
Apr 02 01:01:46 nixos systemd[1]: container@safeff.service: Service hold-off time over, scheduling restart.
Apr 02 01:01:46 nixos systemd[1]: Stopped Container 'safeff'.
Apr 02 01:01:46 nixos systemd[1]: container@safeff.service: Start request repeated too quickly.
Apr 02 01:01:46 nixos systemd[1]: Failed to start Container 'safeff'.
Apr 02 01:01:46 nixos systemd-machined[579]: Machine safeff terminated.
Apr 02 01:01:48 nixos ntpd[503]: Deleting interface #14 ve-safeff, fe80::10c1:3cff:fe86:f4ad%22#123, interface stats: received=0, sent
Apr 02 01:01:55 nixos audit[1]: SERVICE_STOP pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=NetworkManager-dispatcher comm="syst
Apr 02 01:01:55 nixos kernel: audit_printk_skb: 123 callbacks suppressed
Apr 02 01:01:55 nixos kernel: audit: type=1131 audit(1459551715.912:612): pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=Network
lines 977-1001/1001 (END)

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14381
