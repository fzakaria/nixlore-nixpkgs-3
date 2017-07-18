From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kbfs service: init
Date: Tue, 18 Jul 2017 07:10:15 +0000
Message-ID: <25610.c315977822@nixpkgs.nixlore.dev>
In-Reply-To: <25610@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610#issuecomment-315977822
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it requires the mountpoint to be /keybase

The keybase-gui launch script assumes the fs mounted at ```/keybase``` but you can simply launch the binary directly. That's what I do when running ```keybase-gui``` as a systemd service:

```nix
  systemd.user.services.keybase-gui =
    let
      services = [ "keybase.service" "kbfs.service" ];
    in {
      description = "Keybase GUI";
      requires = services;
      after = services;
      serviceConfig = {
        ExecStart = "${pkgs.keybase-gui}/share/keybase/Keybase";
        PrivateTmp = true;
      };
    };
  };
}
```

> Also, the keybase service needs to have a requires and after - I think it should be network-online.service

That is incorrect. ```keybase``` and ```kbfs``` both run as *user* services while ```network.service``` and ```network-online.service``` are *system* services. User services don't know anything about system services.

> because as it stands, even using services.keybase.enable = true and services.kbfs.enable = true in configuration.nix does nothing

That's a different issue. Can you dump your configuration somewhere and we'll see how to get it working?
