From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing service: add syncthing-inotify
Date: Thu, 28 Jul 2016 02:44:56 +0000
Message-ID: <17320.c235785739@nixpkgs.nixlore.dev>
In-Reply-To: <17320@nixpkgs.nixlore.dev>
References: <17320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17320#issuecomment-235785739
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

syncthing-inotify can also be run as a user service, so you need something like this:

```
systemd.user.services =  {
  syncthing-inotify = {
    description = "Monitor Syncthing using inotify";
    after = [ "syncthing.service" ];
    requires = [ "syncthing.service" ];
    serviceConfig = {
      ExecStart = "${lib.getBin pkgs.syncthing-inotify}/bin/syncthing-inotify -logflags=0";
      Restart = "on-failure";
      ProtectSystem = "full";
      ProtectHome = "read-only";
    };
  };
};
```

The above is missing the handling of the `useInotify` flag.
