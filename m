From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] machinectl compliant NixOS installation
Date: Fri, 13 Sep 2019 17:02:26 +0000
Message-ID: <67232.c531315437@nixpkgs.nixlore.dev>
In-Reply-To: <67232@nixpkgs.nixlore.dev>
References: <67232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67232#issuecomment-531315437
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please do not merge this yet. There are still some issues with the functionality in this PR, probably due to the systemd bump recently.

In the generated container, some services seem to fail due to very weird reasons:

```
# systemctl -M my-container --failed                                                                                                                   ~/src/nixpkgs-tmp
  UNIT                                   LOAD   ACTIVE SUB    DESCRIPTION
● nscd.service                           loaded failed failed Name Service Cache Daemon
● systemd-journal-catalog-update.service loaded failed failed Rebuild Journal Catalog
● systemd-logind.service                 loaded failed failed Login Service
● systemd-networkd-wait-online.service   loaded failed failed Wait for Network to be Configured

LOAD   = Reflects whether the unit definition was properly loaded.
ACTIVE = The high-level unit activation state, i.e. generalization of SUB.
SUB    = The low-level unit activation state, values depend on unit type.

4 loaded units listed.
```

```
# systemctl -M my-container status systemd-logind.service                                                                                              ~/src/nixpkgs-tmp
● systemd-logind.service - Login Service
   Loaded: loaded (/nix/store/4vw3gb6dk116y38vwgjv3ymq5mfdcfli-systemd-243/example/systemd/system/systemd-logind.service; enabled; vendor preset: enabled)
  Drop-In: /nix/store/w5v9r1cl65qimpf6jggbaivgl1cgrapb-system-units/systemd-logind.service.d
           └─overrides.conf
   Active: failed (Result: exit-code) since Fri 2019-09-13 18:47:21 CEST; 11min ago
     Docs: man:systemd-logind.service(8)
           man:logind.conf(5)
           https://www.freedesktop.org/wiki/Software/systemd/logind
           https://www.freedesktop.org/wiki/Software/systemd/multiseat
  Process: 242 ExecStartPre=/sbin/modprobe -abq drm (code=exited, status=238/STATE_DIRECTORY)
  Process: 243 ExecStart=/nix/store/4vw3gb6dk116y38vwgjv3ymq5mfdcfli-systemd-243/lib/systemd/systemd-logind (code=exited, status=238/STATE_DIRECTORY)
 Main PID: 243 (code=exited, status=238/STATE_DIRECTORY)
```

Note the `/sbin/modprobe -abq drm` that failed.

Additionally, `machinectl shell` does not work for me.
