From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-coredump: add systemd-coredumpd
Date: Sun, 20 Dec 2026 01:17:17 +0000
Message-ID: <598220.c7878118819@nixpkgs.nixlore.dev>
In-Reply-To: <598220@nixpkgs.nixlore.dev>
References: <598220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598220#issuecomment-7878118819
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> temporary fix is:
> 
> {
>   systemd.services.systemd-coredumpd.enable = false;
> }

Better fix:

```nix
{
      systemd.services.systemd-coredumpd.unitConfig.ConditionKernelVersion = ">=6.19";
      systemd.services.systemd-coredump-register.unitConfig.ConditionKernelVersion = ">=6.19";
}
```
