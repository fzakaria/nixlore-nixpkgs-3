From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cups does not detect my wireless printer
Date: Mon, 09 Mar 2015 21:52:20 +0000
Message-ID: <5409.c77951302@nixpkgs.nixlore.dev>
In-Reply-To: <5409@nixpkgs.nixlore.dev>
References: <5409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5409#issuecomment-77951302
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anybody know what needs to be done? It's a bit annoying that CUPS doesn't detect my printer for 3 months or so. I already tried some things to get CUPS work, like enabling avahii, play with `services.printing.browsedConf` and so on but CUPS is a big black hole for me. Some thoughts:
- `service.printing.browsedConf` is empty. Is this really a good default? What do I need to detect remote printers over LAN (DNSSD)?
- I think there is a little bug:

```
$ systemctl list-units -a | grep cups
  cups-browsed.service                                                                                         loaded    inactive dead      Make remote CUPS printers available locally
  cups.service                                                                                                 not-found inactive dead      cups.service
  cupsd.service                                                                                                loaded    active   running   CUPS Printing Daemon
```

Is this a `cups` != `cupsd` typo?
