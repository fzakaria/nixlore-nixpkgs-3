From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] bulwark: 1.14.2 -> 1.23.0, nixos/bulwark: remove default policies and refer to upstream; update upstream config references, bulwark-plugins: add missing plugins from extension store, bulwark-plugins: update
Date: Fri, 27 Nov 2026 15:16:46 +0000
Message-ID: <574920.c7221858232@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920#issuecomment-7221858232
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127151646.IR72oPowapC7hcgTsyfCUCFVh8_IwN0cf-TzLGY9v28@z>

> I need to investigate why themes in `/var/lib/bulwark/admin/` cannot be deleted during pre-start.

When you copy stuff from the store into /var/lib/bulwark then you are also copying some of the file modes, as the store is R/O the files and directories(!) might end up without the write bit:

```shell
Nov 27 15:12:34 nixos bulwark-pre-start[852]: rm: cannot remove '/var/lib/bulwark/admin/themes/registry.json': Permission denied
Nov 27 15:12:34 nixos systemd[1]: bulwark.service: Control process exited, code=exited, status=1/FAILURE
Nov 27 15:12:34 nixos systemd[1]: bulwark.service: Failed with result 'exit-code'.
Nov 27 15:12:34 nixos systemd[1]: Failed to start bulwark service.

[root@nixos:/var/lib/bulwark]# ls -la /var/lib/bulwark/.
total 24
drwxr-xr-x 6 nobody nogroup 4096 Nov 27 15:12 .
drwx------ 3 root   root    4096 Nov 27 14:17 ..
drwxr-xr-x 3 nobody nogroup 4096 Nov 27 15:12 admin
drwxr-xr-x 2 nobody nogroup 4096 Nov 27 15:12 admin-state
drwxr-xr-x 2 nobody nogroup 4096 Nov 27 14:17 telemetry
drwxr-xr-x 2 nobody nogroup 4096 Nov 27 15:12 version-check

[root@nixos:/var/lib/bulwark]# ls -la /var/lib/bulwark/admin/
total 12
drwxr-xr-x 3 nobody nogroup 4096 Nov 27 15:12 .
drwxr-xr-x 6 nobody nogroup 4096 Nov 27 15:12 ..
dr-xr-xr-x 2 nobody nogroup 4096 Nov 27 15:12 themes
```

Notice the missing `w`'s in the themes folder.

If you change the permissions manually it will work:

```shell
[root@nixos:/var/lib/bulwark]# cd admin

[root@nixos:/var/lib/bulwark/admin]# chmod +w themes

[root@nixos:/var/lib/bulwark/admin]# systemctl restart bulwark

[root@nixos:/var/lib/bulwark/admin]# systemctl status bulwark
● bulwark.service - bulwark service
     Loaded: loaded (/etc/systemd/system/bulwark.service; enabled; preset: ignored)
     Active: active (running) since Fri 2026-11-27 15:15:06 UTC; 6s ago
 Invocation: 813af553bb0f4758a09dfedf17c10f11
    Process: 1233 ExecStartPre=/nix/store/7gb788kk86wwqaf1raqpj5xi99amxm8a-unit-script-bulwark-pre-start/bin/bulwark-pre-start (code=exited, status=0/SUCCES>
   Main PID: 1245 (next-server (v1)
         IP: 0B in, 0B out
         IO: 0B read, 4K written
      Tasks: 11 (limit: 1113)
     Memory: 88.5M (peak: 90.1M)
        CPU: 780ms
     CGroup: /system.slice/bulwark.service
             └─1245 "next-server (v16.4.6)"

Nov 27 15:15:06 nixos bulwark[1245]: - Local:         http://[::1]:3000
Nov 27 15:15:06 nixos bulwark[1245]: - Network:       http://[::]:3000
Nov 27 15:15:06 nixos bulwark[1245]: ✓ Ready in 0ms
Nov 27 15:15:06 nixos bulwark[1245]: ✓ Running next.config took 1.0ms
Nov 27 15:15:06 nixos bulwark[1245]: [INFO ] 2026-11-27T15:15:06.633Z Bulwark Webmail v1.22.0 {"version":"1.22.0"}
Nov 27 15:15:07 nixos bulwark[1245]: [INFO ] 2026-11-27T15:15:07.024Z Admin dashboard disabled (no ADMIN_PASSWORD set)
Nov 27 15:15:07 nixos bulwark[1245]: [INFO ] 2026-11-27T15:15:07.024Z Admin dashboard initialized
Nov 27 15:15:07 nixos bulwark[1245]: [INFO ] 2026-11-27T15:15:07.062Z scheduler: leading {"replica":"nixos-151159"}
Nov 27 15:15:07 nixos bulwark[1245]: [INFO ] 2026-11-27T15:15:07.063Z telemetry: scheduler not started {"consent":"off"}
Nov 27 15:15:07 nixos bulwark[1245]: [INFO ] 2026-11-27T15:15:07.064Z version-check: scheduler started {"nextInMs":30000}

```

You can probably issue `cp` with  `--no-preserve=mode` and it'll use the current umask for the new files which should allow owner/group writing.
