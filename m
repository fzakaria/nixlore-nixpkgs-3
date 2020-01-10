From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3: add passthru.providedSessions
Date: Fri, 10 Jan 2020 16:19:23 +0000
Message-ID: <77410.c573102251@nixpkgs.nixlore.dev>
In-Reply-To: <77410@nixpkgs.nixlore.dev>
References: <77410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77410#issuecomment-573102251
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovesegfault The i3 module uses `services.xserver.windowManager.session`, and this is needed only when using `sessionPackages`.

I did compose a response of how I think this should/can be done, but because you need to hardcode `Exec` and `TryExec` in the session files and support `cfg.package`, it's easier to just generate these.

Though I did notice some things that are not so great in the `i3` module

1. deprecate `services.xserver.windowManager.i3.extraSessionCommands`
```
(mkRenamedOptionModule
  [ "services" "xserver" "windowManager" "i3" "extraSessionCommands" ]
  [ "services" "xserver" "displayManager" "sessionCommands" ])
```

2. deprecate `services.xserver.windowManager.i3.extraPackages`

This is literally an option to use `environment.systemPackages`, it would be better if there was an option to enable/disable these extraPackages that are like customization for i3 in NixOS.
