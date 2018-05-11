From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch restarted X server
Date: Fri, 11 May 2018 14:44:33 +0000
Message-ID: <40218.c388385104@nixpkgs.nixlore.dev>
In-Reply-To: <40218@nixpkgs.nixlore.dev>
References: <40218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40218#issuecomment-388385104
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think #37739 is a bit different (17.09 -> 18.03, IIRC I was fine on nixos-unstable at the time of that issue) but both seem to be related to systemd.

But #39791 could be identical. The same thing happend to me recently on `nixos-unstable` and is reproducible. Unfortunately I didn't had time to have a closer look yet. In my case I suspect that it was due to restarting `systemd-logind` (`After=systemd-logind.service`) or `systemd` (`systemctl daemon-reexec`).

`Restart=always` is fine ("Configures whether the service shall be restarted when the service process exits, is killed, or a timeout is reached", see `man systemd.service`).
