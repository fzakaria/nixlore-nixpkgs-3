From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch to systemd-networkd
Date: Wed, 25 Aug 2021 08:44:29 +0000
Message-ID: <10001.c905305345@nixpkgs.nixlore.dev>
In-Reply-To: <10001@nixpkgs.nixlore.dev>
References: <10001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10001#issuecomment-905305345
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tv42 Thanks! Is that really all you need to configure? It seems I still have to add lines like
```
  networking.interfaces.wlp0s20f3.useDHCP = true;
```
to make it work. Is there a way to tell `systemd-networkd` to manage _all_ devices, even those that might be dynamically plugged in?
