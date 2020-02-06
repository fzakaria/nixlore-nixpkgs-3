From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xfce: use sessionPackages
Date: Thu, 06 Feb 2020 23:59:09 +0000
Message-ID: <78421.c583169969@nixpkgs.nixlore.dev>
In-Reply-To: <78421@nixpkgs.nixlore.dev>
References: <78421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78421#issuecomment-583169969
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could provide both upstream session and our old one but `dm=xfce` with `wm=none` would clash with it.

We could provide option for switching between the two but that would be ugly.

Finally, we could add new option `desktopManager.mixNmatchableDesktops` and have:

```
services.xserver.desktopManager.session = map (desktop: {
      name = "mm-${desktop}";
      bgSupport = true;
      start = ''
        ${pkgs.dex}/bin/dex "${desktop}" &
        waitPID=$!
      '';
    }) cfg.desktopManager.mixNmatchableDesktops;
```

and then add `desktopManager.mixNmatchableDesktops = "xfce";` to this module.
