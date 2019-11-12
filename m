From: "boxofrox" <boxofrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start 200 nixos-containers
Date: Tue, 12 Nov 2019 20:57:12 +0000
Message-ID: <67970.c553110827@nixpkgs.nixlore.dev>
In-Reply-To: <67970@nixpkgs.nixlore.dev>
References: <67970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67970#issuecomment-553110827
X-GitHub-Login: boxofrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that `systemctl show` will print details about a service unit.  Despite `LimitNOFILE=125K:1M`, `systemctl show` reports the same values 1024:524288 I observed.

```
[vm@test-nixos:~]$ systemctl show print-file-limits.service | grep NO
LimitNOFILE=524288
LimitNOFILESoft=1024
```

So I switched from `LimitNOFILE=125K:1M` to `LimitNOFILE=1M`.  `systemctl show` still reports 1024:524288.

Okay, drop the units.  Use `LimitNOFILE=1000000`.  `systemctl show` changed and reports 1000000:1000000.  And print-file-limits.services reports the same.

~It appears the bit about file units in https://jlk.fjfi.cvut.cz/arch/manpages/man/systemd-system.conf.5 is broken?~ *Nevermind. Per man page "...may be used for resource limits measured in **bytes**."*

`LimitNOFILE=125000:1000000` also works.

```
[vm@test-nixos:~]$ journalctl -u print-file-limits.service --no-pager -e
-- Logs begin at Tue 2019-11-12 17:00:52 UTC, end at Tue 2019-11-12 20:36:04 UTC. --
Nov 12 20:35:43 test-nixos print-file-limits[518]: RLIMIT_NOFILE soft(125000) hard(1000000)
```

Mystery solved with LimitNOFILE. :tada:
