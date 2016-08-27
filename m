From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] DisplayLink driver and module
Date: Sat, 27 Aug 2016 20:33:35 +0000
Message-ID: <18041.c242939263@nixpkgs.nixlore.dev>
In-Reply-To: <18041@nixpkgs.nixlore.dev>
References: <18041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18041#issuecomment-242939263
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed nixos config to  `services.xserver.videoDrivers = [ "displaylink" "modesetting" ];`

```
chris@renzo ~> systemctl status displaylink
● displaylink.service - DisplayLink Manager Service
   Loaded: loaded (/nix/store/zfircz0a4yvv9zgrgjz57cpmdrkhzcag-unit-displaylink.service/displaylink.service; bad; vendor preset: enabled)
   Active: activating (auto-restart) (Result: exit-code) since Sat 2016-08-27 16:31:22 EDT; 4s ago
  Process: 2396 ExecStart=/nix/store/i1sipyqyjd9flmsn181iqdpz6xh3wjpy-displaylink-1.1.62/bin/DisplayLinkManager (code=exited, status=127)
 Main PID: 2396 (code=exited, status=127)

Aug 27 16:31:22 renzo systemd[1]: displaylink.service: Unit entered failed state.
Aug 27 16:31:22 renzo systemd[1]: displaylink.service: Failed with result 'exit-code'.
```

And from journald:

```
Aug 27 16:32:36 renzo DisplayLinkManager[2979]: /nix/store/i1sipyqyjd9flmsn181iqdpz6xh3wjpy-displaylink-1.1.62/bin/DisplayLinkManager: error while loading shared libraries: libusb-1.0.so.0: cannot open shared object file: No such file or directory
```
