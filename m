From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix #48917 by setting SYSTEMD_TIMEDATED_NTP_SERVICES
Date: Wed, 24 Oct 2018 04:58:57 +0000
Message-ID: <48919.c432513194@nixpkgs.nixlore.dev>
In-Reply-To: <48919@nixpkgs.nixlore.dev>
References: <48919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48919#issuecomment-432513194
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't this is necessary for ```systemd-timesyncd```: 

```
peter@mildred:~ $ timedatectl
               Local time: Wed 2018-10-24 12:58:01 +08
           Universal time: Wed 2018-10-24 04:58:01 UTC
                 RTC time: Wed 2018-10-24 04:58:01
                Time zone: Asia/Singapore (+08, +0800)
System clock synchronized: yes
              NTP service: active
          RTC in local TZ: no
```

This is just with ```services.timesyncd.enable = true;``` and no other modifications.
