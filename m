From: "reinux" <reinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos forwardports not working for me
Date: Sat, 07 Jun 2025 20:51:21 +0000
Message-ID: <28721.c2953009558@nixpkgs.nixlore.dev>
In-Reply-To: <28721@nixpkgs.nixlore.dev>
References: <28721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28721#issuecomment-2953009558
X-GitHub-Login: reinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I found a configuration that works on [serverfault](https://serverfault.com/a/913265):

```
iptables -t nat -I PREROUTING -p tcp -d x.x.104.49 --dport 22 -j DNAT --to-destination 192.168.122.20:22
iptables -I FORWARD -m state -d 192.168.122.20/24 --state NEW,RELATED,ESTABLISHED -j ACCEPT
```

Key difference here seems to be the -I, which inserts the rule into the chain, as opposed to -A, which appends it.

That suggests there's something stateful going on here though, so maybe it'll break again in the future. Yikes.

Maybe that's part of why `networking.nat` isn't working too?
