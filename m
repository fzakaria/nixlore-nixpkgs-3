From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtual box service fail to start
Date: Tue, 09 Jun 2015 14:47:34 +0000
Message-ID: <8246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8246
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
systemctl status -l vboxnet0.service
● vboxnet0.service - VirtualBox vboxnet0 Interface
   Loaded: loaded (/nix/store/p24dnbh80j07nnxf4j7nzv6fzv4jz29c-unit-vboxnet0.service/vboxnet0.service)
   Active: active (exited) since Tue 2015-06-09 10:41:29 EDT; 2min 1s ago
  Process: 1690 ExecStart=/nix/store/hmz93hvsfmx0yv5g3rqf2x2xifvw6hvy-unit-script/bin/vboxnet0-start (code=exited, status=0/SUCCESS)
 Main PID: 1690 (code=exited, status=0/SUCCESS)
   CGroup: /system.slice/vboxnet0.service

Jun 09 10:41:29 bob vboxnet0-start[1690]: 00:00:00.000226 main     Executable: /nix/store/j3y153knpykx6x1f14bzhgq16np2g8zv-virtualbox-4.3.24-3.18.13/libexec/virtualbox/VBoxSVC
Jun 09 10:41:29 bob vboxnet0-start[1690]: 00:00:00.000227 main     Process ID: 1848
Jun 09 10:41:29 bob vboxnet0-start[1690]: 00:00:00.000227 main     Package type: LINUX_64BITS_GENERIC (OSE)
Jun 09 10:41:29 bob vboxnet0-start[1690]: 00:00:00.781763 nspr-2   Successfully initialised host USB using sysfs
Jun 09 10:41:29 bob vboxnet0-start[1690]: 00:00:00.788469 nspr-2   HostDnsMonitorProxy::notify
Jun 09 10:41:29 bob vboxnet0-start[1690]: 00:00:00.788485 nspr-2   HostDnsMonitorProxy: Host's DNS information updated:
Jun 09 10:41:29 bob vboxnet0-start[1690]: 00:00:00.789785 nspr-2   VDInit finished
Jun 09 10:41:29 bob vboxnet0-start[1690]: 00:00:00.790967 nspr-2   ERROR [COM]: aRC=NS_ERROR_FAILURE (0x80004005) aIID={1254a96a-ae57-4484-946a-22d86c1f98af} aComponent={SystemProperties} aText={Cannot determine default Guest Additions ISO location. Most likely they are not available}, preserve=false
Jun 09 10:41:29 bob vboxnet0-start[1690]: 00:00:00.801950 nspr-2   NetIfAdpCtlOut: VBoxNetAdpCtl: Error while retrieving link status for vboxnet0: VBoxNetAdpCtl: ioctl failed: Operation not supported
Jun 09 10:41:29 bob systemd[1]: Started VirtualBox vboxnet0 Interface.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8246
