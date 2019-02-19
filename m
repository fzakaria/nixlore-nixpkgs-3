From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar: init at 0.4.0
Date: Tue, 19 Feb 2019 12:24:15 +0000
Message-ID: <54627.c465108957@nixpkgs.nixlore.dev>
In-Reply-To: <54627@nixpkgs.nixlore.dev>
References: <54627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54627#issuecomment-465108957
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @primeos I am interested in implement sway's recommed [systemd integration](https://github.com/swaywm/sway/wiki/Systemd-integration) in NixOS. Any feedback to this module would be welcome, especially on how to pass the `SWAYSOCK` variable to waybay and others (without a call to `systemctl --user import-environment ...`).

Sorry for my late response, I'm not a huge fan of systemd user units (at least ATM) and therefore also not that familiar with them.

There should be multiple ways to pass `SWAYSOCK` but I'm not sure which one is the best. It would be nice if `SWAYSOCK` could be inherited by having a dependency on `sway.service` but I assume this isn't the case. It should be possible to use `systemctl --user import-environment SWAYSOCK` from withing `sway.service` but that solution could get a bit complicated (doesn't seem like the worst idea though). Another approach would be to hard-code `SWAYSOCK` but this will become problematic if users need multiple Sway sessions (though that most likely won't work well with systemd anyway) and might cause other problems. Using systemd environment file generators (`man systemd.environment-generator`) should also be possible for a more dynamic approach.

But in any case it might be best to first check how other units are solving this problem.
