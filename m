From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to start Network Time Synchronization.
Date: Sun, 10 Dec 2017 20:01:08 +0000
Message-ID: <31540.c350577232@nixpkgs.nixlore.dev>
In-Reply-To: <31540@nixpkgs.nixlore.dev>
References: <31540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31540#issuecomment-350577232
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. https://gist.github.com/MrSorcus/c23ce7dbdf6934cfdd586286f74742b3 dmesg after reboot.

2. Change to `yes` return error.
```
root@nixos_laptop> nixos-rebuild test                                                                                                                                                                                                                                        ~
building Nix...
building the system configuration...
activating the configuration...
setting up /etc...
setting up tmpfiles
warning: the following units failed: systemd-timesyncd.service

● systemd-timesyncd.service - Network Time Synchronization
   Loaded: loaded (/nix/store/5ijmyixzs9a21rv58dz7ncbanybkibmk-systemd-234/example/systemd/system/systemd-timesyncd.service; enabled; vendor preset: enabled)
  Drop-In: /nix/store/vqrd0f7k2f44zairhmsbyhldk5bahb9h-system-units/systemd-timesyncd.service.d
           └─overrides.conf
   Active: failed (Result: exit-code) since Sun 2017-12-10 19:51:33 UTC; 18ms ago
     Docs: man:systemd-timesyncd.service(8)
  Process: 476 ExecStart=/nix/store/5ijmyixzs9a21rv58dz7ncbanybkibmk-systemd-234/lib/systemd/systemd-timesyncd (code=exited, status=226/NAMESPACE)
 Main PID: 476 (code=exited, status=226/NAMESPACE)

Dec 10 19:51:33 nixos_laptop systemd[1]: systemd-timesyncd.service: Unit entered failed state.
Dec 10 19:51:33 nixos_laptop systemd[1]: systemd-timesyncd.service: Failed with result 'exit-code'.
Dec 10 19:51:33 nixos_laptop systemd[1]: systemd-timesyncd.service: Service has no hold-off time, scheduling restart.
Dec 10 19:51:33 nixos_laptop systemd[1]: Stopped Network Time Synchronization.
Dec 10 19:51:33 nixos_laptop systemd[1]: systemd-timesyncd.service: Start request repeated too quickly.
Dec 10 19:51:33 nixos_laptop systemd[1]: Failed to start Network Time Synchronization.
Dec 10 19:51:33 nixos_laptop systemd[1]: systemd-timesyncd.service: Unit entered failed state.
Dec 10 19:51:33 nixos_laptop systemd[1]: systemd-timesyncd.service: Failed with result 'exit-code'.
warning: error(s) occurred while switching to the new configuration
```
