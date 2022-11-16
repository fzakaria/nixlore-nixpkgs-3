From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtimed fails to set time zone
Date: Wed, 16 Nov 2022 19:59:03 +0000
Message-ID: <68489.c1317594873@nixpkgs.nixlore.dev>
In-Reply-To: <68489@nixpkgs.nixlore.dev>
References: <68489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68489#issuecomment-1317594873
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovesegfault Would you be willing to share the relevant configuration? [GeoClue2 is already enabled as part of setting `services.localtime.enable = true`](https://github.com/NixOS/nixpkgs/blob/22.05/nixos/modules/services/system/localtime.nix), but clearly something is still missing for it to work out of the box. I've [tried it](https://gitlab.com/engmark/root/-/merge_requests/257/diffs?diff_id=534306515) on at least three machines now several times since I reported this two years ago. See also #67673.

Relevant logs after [simplifying the settings even more](https://gitlab.com/engmark/root/-/merge_requests/257/diffs?diff_id=535092045), applying, and rebooting:

```console
$ journalctl --boot --unit=geoclue.service
Nov 16 20:11:33 whenua systemd[1]: Starting Location Lookup Service...
Nov 16 20:11:34 whenua systemd[1]: Started Location Lookup Service.
$ journalctl --boot --unit=localtime.service
Nov 16 20:11:33 whenua systemd[1]: Started Timezone Updater Daemon.
$ timedatectl
               Local time: Wed 2022-11-16 20:20:34 UTC
           Universal time: Wed 2022-11-16 20:20:34 UTC
                 RTC time: Wed 2022-11-16 20:20:34
                Time zone: UTC (UTC, +0000)
System clock synchronized: yes
              NTP service: active
          RTC in local TZ: no
```
