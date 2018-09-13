From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Miniupnpd and bittorrent improvements
Date: Thu, 13 Sep 2018 21:03:35 +0000
Message-ID: <46443.c421152444@nixpkgs.nixlore.dev>
In-Reply-To: <46443@nixpkgs.nixlore.dev>
References: <46443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46443#issuecomment-421152444
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@miniupnp Can you shed some light on what miniupnpcd does? And maybe good ways to debug problems? I'm trying to write a test using a few vms to make sure the core functionality of miniupnpcd always works in NixOS.

The chain MINIUPNPCD is created in iptables.

The following also succeeds:

```
upnpc -a ${...} 9000 9000 TCP
```

But then I don't see the any output from:

```
upnpc -l
```

I don't see much happening in miniupnpcd and I don't see iptables changing using:

```
iptables --list-rules
```

I have very little understanding of iptables, but I guessed that would change by miniupnpd.

Do you have some suggestions on ways to debug this problem?
