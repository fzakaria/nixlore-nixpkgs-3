From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/desktop-managers/xterm: Disable by default
Date: Fri, 06 Sep 2019 15:14:52 +0000
Message-ID: <67355.c528895460@nixpkgs.nixlore.dev>
In-Reply-To: <67355@nixpkgs.nixlore.dev>
References: <67355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67355#issuecomment-528895460
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I think I understand that [any wrapped session will end up using `~/.xsession`](https://github.com/NixOS/nixpkgs/blob/4a1189e0abdbe26e34fc05555cf49c25583dfe3d/nixos/modules/services/x11/display-managers/default.nix#L110-L113) when it exists.

So, not exactly, but almost. I'm thinking about:

```nix
{
  services.xserver.desktopManager.xsession.enable = true;
}
```

But the implementation could be the same or about the same as the [`xterm` desktopManager](https://github.com/NixOS/nixpkgs/blob/0d79decdb3ba7da459aafb002745a10bb97141bb/nixos/modules/services/x11/desktop-managers/xterm.nix#L25-L30). The main difference I can see that would be helpful is launching the terminal or another dialog explaining that `~/.xession` should exist when using that session type.

This only ends up being a coat of sugar around the existing infra. Though it ends up being helpful in signalling "I want to use my home directory's ~/.xsession". That is, rather than defining the xsession commands at the system level.

Does this make sense?
