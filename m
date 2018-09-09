From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Miniupnpd and bittorrent improvements
Date: Sun, 09 Sep 2018 20:37:37 +0000
Message-ID: <46443.c419743307@nixpkgs.nixlore.dev>
In-Reply-To: <46443@nixpkgs.nixlore.dev>
References: <46443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46443#issuecomment-419743307
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgillich You seem to have more experience with miniupnpd than I do. What I'm running into is the following:

```
client1: must succeed: upnpc -l
router# [   18.270599] miniupnpd[578]: chain MINIUPNPD not found
```

`miniupnpd` does not seem to be able to find the iptables chain `MINIUPNPD` as defined here:

https://github.com/NixOS/nixpkgs/blob/0f1de2ea9fd7f92e745a1ace6f24e73ae750d14f/nixos/modules/services/networking/miniupnpd.nix#L61-L70

Do you have any idea what could be the problem here?
