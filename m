From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Allow to override serviceConfig
Date: Mon, 16 Sep 2019 15:09:41 +0000
Message-ID: <41446.c531821073@nixpkgs.nixlore.dev>
In-Reply-To: <41446@nixpkgs.nixlore.dev>
References: <41446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41446#issuecomment-531821073
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you try to override just the restart option, as suggested by OP?

```
{ systemd.services.nagios.serviceConfig.Restart = lib.mkForce "no"; }
```
