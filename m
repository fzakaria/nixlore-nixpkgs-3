From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: logToJournal breaks when journald is stopped and started
Date: Fri, 30 Sep 2016 13:56:51 +0000
Message-ID: <16096.c250750745@nixpkgs.nixlore.dev>
In-Reply-To: <16096@nixpkgs.nixlore.dev>
References: <16096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16096#issuecomment-250750745
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, I think that what I really did hit was not a journald's problem but `switch-to-configuration.pl`'s:

```
 nixpkgs git:(stable) ✗ sudo nixos-rebuild switch
...
stopping the following units: systemd-journald.service
Warning: Stopping systemd-journald.service, but it can still be activated by:
  systemd-journald-dev-log.socket
  systemd-journald-audit.socket
  systemd-journald.socket
activating the configuration...
setting up /etc...
restarting the following units: systemd-journald.service
starting the following units: systemd-journald.service
 nixpkgs git:(stable) ✗ cat /etc/systemd/system/systemd-journald.service.d/overrides.conf
...
X-StopIfChanged=false

 nixpkgs git:(stable) ✗ 
```

Any ideas?
