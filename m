From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kbfs service: init
Date: Thu, 03 Aug 2017 03:25:56 +0000
Message-ID: <25610.c319857844@nixpkgs.nixlore.dev>
In-Reply-To: <25610@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610#issuecomment-319857844
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is my entire keybase.nix config:

```nix
{ config, lib, pkgs, ... }:

let
  slice = "keybase.slice";

in {
  services.kbfs = {
    enable = true;
    mountPoint = "%t/kbfs";
    extraFlags = [
      "-label %u"
    ];
  };

  systemd.user.services = {
    keybase.serviceConfig.Slice = slice;
    kbfs = {
      environment = {
        KEYBASE_RUN_MODE = "prod";
      };
      serviceConfig.Slice = slice;
    };

    keybase-gui =
    let
      services = [ "keybase.service" "kbfs.service" ];
    in {
      description = "Keybase GUI";
      requires = services;
      after = services;
      serviceConfig = {
        ExecStart = "${pkgs.keybase-gui}/share/keybase/Keybase";
        PrivateTmp = true;
        Slice = slice;
      };
    };
  };
}
```

Then ```systemctl --user start keybase-gui``` brings up the GUI and starts whatever needs to be started.
