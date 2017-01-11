From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iptables: Issues with additional chains (iptables -N)
Date: Wed, 11 Jan 2017 20:36:29 +0000
Message-ID: <21737.c271986452@nixpkgs.nixlore.dev>
In-Reply-To: <21737@nixpkgs.nixlore.dev>
References: <21737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21737#issuecomment-271986452
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `networking.firewall.extraStopCommands` if this is an issue for you, e.g.:

```
networking.firewall.extraStopCommands = ''
  iptables -F demo-fw
  iptables -X demo-fw
'';
```
