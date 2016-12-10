From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ClamAV/clamscan doesn't work
Date: Sat, 10 Dec 2016 13:26:44 +0000
Message-ID: <21006.c266208025@nixpkgs.nixlore.dev>
In-Reply-To: <21006@nixpkgs.nixlore.dev>
References: <21006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21006#issuecomment-266208025
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and the clamd service fails too, with no explanation why:

```
$ sudo systemctl status clamd
● clamd.service - ClamAV daemon (clamd)
   Loaded: loaded (/nix/store/h497gvq327r4lkznkgnw5ivkbk69l384-unit-clamd.service/clamd.service; bad; vendor preset: enabled)
   Active: failed (Result: start-limit-hit) since lø. 2016-12-10 13:37:56 CET; 47min ago
  Process: 3401 ExecStart=/nix/store/bxznnzjr3bqq41f7w0ir9vg8r4hgs5ky-clamav-0.99.2/bin/clamd --config-file=/nix/store/43jdpl7abna2y1axdhzmbh0cymgj86y4-clamd.conf (code=exited, status=203/EXEC)
  Process: 3394 ExecStartPre=/nix/store/c3p4n1qphdw5winyl2fii3d4hq72jz95-unit-script/bin/clamd-pre-start (code=exited, status=0/SUCCESS)

des. 10 13:37:46 mini systemd[1]: clamd.service: Control process exited, code=exited status=203
des. 10 13:37:46 mini systemd[1]: Failed to start ClamAV daemon (clamd).
des. 10 13:37:46 mini systemd[1]: clamd.service: Unit entered failed state.
des. 10 13:37:46 mini systemd[1]: clamd.service: Failed with result 'exit-code'.
des. 10 13:37:56 mini systemd[1]: clamd.service: Service hold-off time over, scheduling restart.
des. 10 13:37:56 mini systemd[1]: Stopped ClamAV daemon (clamd).
des. 10 13:37:56 mini systemd[1]: clamd.service: Start request repeated too quickly.
des. 10 13:37:56 mini systemd[1]: Failed to start ClamAV daemon (clamd).
des. 10 13:37:56 mini systemd[1]: clamd.service: Unit entered failed state.
des. 10 13:37:56 mini systemd[1]: clamd.service: Failed with result 'start-limit-hit'.
```

/var/log/clamav/ is empty.
