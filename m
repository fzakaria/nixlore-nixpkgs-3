From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plex fails to start due to permissions problem
Date: Tue, 21 Mar 2017 19:09:03 +0000
Message-ID: <24090.c288186679@nixpkgs.nixlore.dev>
In-Reply-To: <24090@nixpkgs.nixlore.dev>
References: <24090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24090#issuecomment-288186679
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens will give that a look, thanks!

@pjones - that's actually what I tried first, that results in plex failing to start:

```
$ systemctl status plex
● plex.service - Plex Media Server
   Loaded: loaded (/nix/store/n9lnz3dgn42dbk8sfrakl74c1k67k5yw-unit-plex.service/plex.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Tue 2017-03-21 14:07:00 CDT; 412ms ago
  Process: 15532 ExecStart=/bin/sh -c /nix/store/wywsml8sybwkfgjpxnvh4akf147p4l0i-plex-1.3.3.3148/usr/lib/plexmediaserver/Plex\ Media\ Server (code=exited, status=255)
  Process: 15511 ExecStartPre=/nix/store/n3brk8k2908n1zrkkl522jydnq523p62-unit-script/bin/plex-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 15532 (code=exited, status=255)
      CPU: 120ms

Mar 21 14:07:00 dtznix systemd[1]: plex.service: Failed with result 'exit-code'.
Mar 21 14:07:00 dtznix systemd[1]: plex.service: Service hold-off time over, scheduling restart.
Mar 21 14:07:00 dtznix systemd[1]: Stopped Plex Media Server.
Mar 21 14:07:00 dtznix systemd[1]: plex.service: Start request repeated too quickly.
Mar 21 14:07:00 dtznix systemd[1]: Failed to start Plex Media Server.
Mar 21 14:07:00 dtznix systemd[1]: plex.service: Unit entered failed state.
Mar 21 14:07:00 dtznix systemd[1]: plex.service: Failed with result 'exit-code'.
```

Which is why I ended up trying to run the program myself to see what was going wrong.
