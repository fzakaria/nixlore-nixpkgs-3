From: "svalaskevicius" <svalaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot configure systemd sleep settings
Date: Tue, 17 Sep 2019 16:35:00 +0000
Message-ID: <68974.c532299813@nixpkgs.nixlore.dev>
In-Reply-To: <68974@nixpkgs.nixlore.dev>
References: <68974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68974#issuecomment-532299813
X-GitHub-Login: svalaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually.. I tried with
```
  environment.etc."systemd/sleep.conf".text = ''
[Sleep]
AllowSuspend=yes
AllowHibernation=no
AllowSuspendThenHibernate=no
#AllowHybridSleep=yes
#SuspendMode=
#SuspendState=mem standby freeze
#HibernateMode=platform shutdown
#HibernateState=disk
#HybridSleepMode=suspend platform shutdown
#HybridSleepState=disk
#HibernateDelaySec=180min
'';
```


it gets two [Sleep] sections now.. but maybe it'll help :)
