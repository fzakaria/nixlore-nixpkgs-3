From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcron systab not loaded
Date: Mon, 09 Oct 2017 00:52:52 +0000
Message-ID: <25072.c335050990@nixpkgs.nixlore.dev>
In-Reply-To: <25072@nixpkgs.nixlore.dev>
References: <25072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25072#issuecomment-335050990
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... I seem to be hitting this very same problem with fcron on `17.03.1890.41c9543f84 (Gorilla)` (which should include the fixing commit):
```nix
  services.fcron = {
    enable = true;
    systab =
      ''
        1 /bin/sh -c echo
      '';
  };
```
gives me the following logs:
```
fcron-pre-start[20497]: 2017-10-09 02:47:23 ERROR open_as_user(): file /nix/store/8fyzdr1na1q1shl5693r7bm2y9cyipsk-systab is not a regular file: Success
fcron-pre-start[20497]: 2017-10-09 02:47:23 ERROR Could not open file /nix/store/8fyzdr1na1q1shl5693r7bm2y9cyipsk-systab: Success
fcron-pre-start[20497]: 2017-10-09 02:47:23 ERROR fcron child aborted: this does not affect the main fcron daemon, but this may prevent a job from being run or an email from being sent.
systemd[1]: Starting fcron daemon...
fcrontab[20499]: open_as_user(): file /nix/store/8fyzdr1na1q1shl5693r7bm2y9cyipsk-systab is not a regular file: Success
systemd[1]: Started fcron daemon.
fcrontab[20499]: Could not open file /nix/store/8fyzdr1na1q1shl5693r7bm2y9cyipsk-systab: Success
fcrontab[20499]: fcron child aborted: this does not affect the main fcron daemon, but this may prevent a job from being run or an email from being sent.
fcron[20503]: fcron[20503] 3.2.1 started
fcron[20503]: @reboot jobs will only be run at computer's startup.
fcron[20503]: updating configuration from /var/spool/fcron
```

Would anyone have a pointer as to what could be going wrong? I've checked and the `fcrontab` in the systemd unit is correctly the wrapped one.
