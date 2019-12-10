From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Tue, 10 Dec 2019 03:13:05 +0000
Message-ID: <53843.c563667773@nixpkgs.nixlore.dev>
In-Reply-To: <53843@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#issuecomment-563667773
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, if we're fine breaking some backwards compatibility, that would be ideal.

I am always up for that :smiling_imp: 

> Not sure I follow, something like `services.xserver.displayManager.session.package`?

We could remove the `apply` from `displayManager.session`. And add something like the following to the display manager module:

```nix
  services.xserver.displayManager.sessionPackages =
    let
      dms = filter (s: s.manage == "desktop") cfg.session;
      wms = filter (s: s.manage == "window") cfg.session;
    in
      map
        (d: w: let
          script = xsession …;
        in writeTextFile {
          name = "${dmName}${optionalString (w.name != "none") ("+" + w.name)}-xsession";
          destination = "/share/xsessions/${dmName}${optionalString (w.name != "none") ("+" + w.name)}.desktop";
          text = ''
            [Desktop Entry]
            Name=${dmName}${optionalString (w.name != "none") ("+" + w.name)}
            Exec=${script}
            TryExec=${script}
            Type=Application
          '';
        } // {
          providedSessions = [ "${dmName}${optionalString (w.name != "none") ("+" + w.name)}" ];
        })
        (crossLists dms wms);
```
