From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcron systab not loaded
Date: Mon, 09 Oct 2017 10:46:30 +0000
Message-ID: <25072.c335122853@nixpkgs.nixlore.dev>
In-Reply-To: <25072@nixpkgs.nixlore.dev>
References: <25072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25072#issuecomment-335122853
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also noticed fcrontab needs itself in PATH: e34e28e573568a0cad99d3e6aec3f78408d9cdbc

the following works for me:

```
  services = {
    fcron = {
      enable = true;
      systab = ''
        @ 1 /bin/sh -c "echo hello world"
      '';
    };
 };
```

```
Oct 09 11:41:49 turingmachine systemd[1]: Starting fcron daemon...
Oct 09 11:41:49 turingmachine fcrontab[20907]: installing file /nix/store/dl89ilccp1clqx4zim3fjp7hy2acc5kv-systab for user systab
Oct 09 11:41:49 turingmachine fcron-pre-start[20900]: 2017-10-09 11:41:49  INFO installing file /nix/store/dl89ilccp1clqx4zim3fjp7hy2acc5kv-systab for user systab
Oct 09 11:41:49 turingmachine fcron-pre-start[20900]: fcron is not running :
Oct 09 11:41:49 turingmachine fcron-pre-start[20900]:   modifications will be taken into account at its next execution.
Oct 09 11:41:49 turingmachine fcron[20930]: fcron[20930] 3.2.1 started
Oct 09 11:41:49 turingmachine systemd[1]: Started fcron daemon.
Oct 09 11:41:49 turingmachine fcron[20930]: @reboot jobs will only be run at computer's startup.
Oct 09 11:41:49 turingmachine fcron[20930]: updating configuration from /var/spool/fcron
Oct 09 11:41:49 turingmachine fcron[20930]: adding file systab
Oct 09 11:41:49 turingmachine fcron[20930]: adding new file systab
Oct 09 11:42:49 turingmachine fcron[22735]: Job '/bin/sh -c "echo hello world"' started for user systab (pid 22737)
Oct 09 11:42:49 turingmachine fcron[22735]: Job '/bin/sh -c "echo hello world"' completed (mailing output)
Oct 09 11:42:49 turingmachine sSMTP[22735]: Creating SSL connection to host
```
