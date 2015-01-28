From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vboxnet0.service failed
Date: Wed, 28 Jan 2015 21:42:03 +0000
Message-ID: <6037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6037
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just activated `services.virtualboxHost.enable` and had to recognize that my machine takes almost 3 minutes to start:

```
$ systemd-analyze blame
    2min 19.714s vboxnet0.service
          3.381s systemd-remount-fs.service
          1.662s systemd-udev-settle.service
          [...]
```

```
$ systemctl status -l vboxnet0.service
● vboxnet0.service - VirtualBox vboxnet0 Interface
   Loaded: loaded (/nix/store/3gvwsj2nzynp0zlcrmbkf128jd5gs39l-unit-vboxnet0.service/vboxnet0.service)
   Active: failed (Result: exit-code) since Mi 2015-01-28 22:27:10 CET; 9min ago
  Process: 1600 ExecStart=/nix/store/ady78xbk0rmaj53rpyy3h5xdf8fxci5v-unit-script/bin/vboxnet0-start (code=exited, status=1/FAILURE)
 Main PID: 1600 (code=exited, status=1/FAILURE)

Jan 28 22:27:10 moon vboxnet0-start[1600]: VBoxManage: error: Assertion failed: [SUCCEEDED(hrc)] at '/tmp/nix-build-virtualbox-4.3.20-3.18.3.drv-0/VirtualBox-4.3.20/src/VBox/Main/src-server/HostImpl.cpp' (1303) in virtual nsresult Host::CreateHostOnlyNetworkInterface(IHostNetworkInterface**, IProgress**).
Jan 28 22:27:10 moon vboxnet0-start[1600]: VBoxManage: error: COM RC = NS_ERROR_FAILURE (0x80004005).
Jan 28 22:27:10 moon vboxnet0-start[1600]: VBoxManage: error: Please contact the product vendor!
Jan 28 22:27:10 moon vboxnet0-start[1600]: VBoxManage: error: Details: code NS_ERROR_FAILURE (0x80004005), component Host, interface IHost, callee nsISupports
Jan 28 22:27:10 moon vboxnet0-start[1600]: VBoxManage: error: Context: "CreateHostOnlyNetworkInterface (hif.asOutParam(), progress.asOutParam())" at line 62 of file VBoxManageHostonly.cpp
Jan 28 22:27:10 moon systemd[1]: vboxnet0.service: main process exited, code=exited, status=1/FAILURE
Jan 28 22:27:10 moon systemd[1]: Failed to start VirtualBox vboxnet0 Interface.
Jan 28 22:27:10 moon systemd[1]: Unit vboxnet0.service entered failed state.
Jan 28 22:27:10 moon systemd[1]: vboxnet0.service failed.
```

Any idea?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6037
