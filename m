From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd user timers will not start
Date: Wed, 15 Feb 2017 12:50:32 +0000
Message-ID: <22807.c280002459@nixpkgs.nixlore.dev>
In-Reply-To: <22807@nixpkgs.nixlore.dev>
References: <22807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22807#issuecomment-280002459
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this test case. Looking at the log, seems like startAt used to be availible too, but now the option is not recognized.
```
    systemd.user.services.huhu = {
       description = "meh";
       wantedBy = [ "default.target" ];
       serviceConfig.ExecStart = "/bin/sh -c 'printf HUHU!'";
       # startAt = [ "*:*:0/30" "*:0/1:15" ];
    };

    systemd.user.timers.huhu = {
       wantedBy = [ "timers.target" ];
       timerConfig = {
          OnCalendar = "*-*-* 22:00:00";
          Persistent = "true";
          WakeSystem = "true";
       };
    };
```

```
~ $ systemctl --user list-timers --all
NEXT LEFT LAST PASSED UNIT       ACTIVATES
n/a  n/a  n/a  n/a    huhu.timer huhu.service
```
