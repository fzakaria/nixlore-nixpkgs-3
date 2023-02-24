From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cron: locale to en_US.UTF-8 ... failed
Date: Fri, 24 Feb 2023 21:37:44 +0000
Message-ID: <48642.c1444547324@nixpkgs.nixlore.dev>
In-Reply-To: <48642@nixpkgs.nixlore.dev>
References: <48642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48642#issuecomment-1444547324
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More googling reveals that this (cron jobs not reading `/etc/profile`) is not a NixOS specific problem, see <https://www.baeldung.com/linux/load-env-variables-in-cron-job> for example. The effects are worse on NixOS, because without `/etc/set-environment`, many things just don’t work, though.

Unfortunately, just setting
```
BASH_ENV=/etc/profile
```
or
```
ENV=/etc/profile
```
in the crontab does not work (at least here, cron invokes the shell as `sh`, non-interactive, and then the shell does not read any files).

But prefixing every job command with `. /etc/profile` helps.

Maybe that’s just normal behaviour…
