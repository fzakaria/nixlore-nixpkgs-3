From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: First call to D-Bus services fail
Date: Sat, 28 Sep 2019 08:10:26 +0000
Message-ID: <69788.c536164722@nixpkgs.nixlore.dev>
In-Reply-To: <69788@nixpkgs.nixlore.dev>
References: <69788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69788#issuecomment-536164722
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the key part of my DE definition:
```
    services.xserver.enable = true;
    services.xserver.desktopManager.session = lib.singleton {
      manage = "desktop";
      name = "vaakko";
      bgSupport = false;
      start = ''
        ${pkgs.i3}/bin/i3 &
        waitPID=$!

        until ${pkgs.i3}/bin/i3-msg
        do
          echo "Waiting for i3 socket.."
        done
      '';
    };
```
