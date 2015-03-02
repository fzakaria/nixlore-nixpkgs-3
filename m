From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timer units should be started / restarted on switch
Date: Mon, 02 Mar 2015 22:26:10 +0000
Message-ID: <6632.c76840282@nixpkgs.nixlore.dev>
In-Reply-To: <6632@nixpkgs.nixlore.dev>
References: <6632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6632#issuecomment-76840282
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies, I figured that out just now while trying to fix the issue. Thanks!

In case someone fins this, the section should look like this:

```
    systemd.timers."backups" = {
      wantedBy = [ "timers.target" ];
      timerConfig.OnBootSec = "15min";
      timerConfig.OnUnitActiveSec = "70min";
      timerConfig.Unit = "backups.service";
    };
```
