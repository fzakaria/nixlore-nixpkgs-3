From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing service: add syncthing-inotify
Date: Fri, 29 Jul 2016 06:14:44 +0000
Message-ID: <17320.c236102902@nixpkgs.nixlore.dev>
In-Reply-To: <17320@nixpkgs.nixlore.dev>
References: <17320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17320#issuecomment-236102902
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj :  

```
    environment.systemPackages =
      [ cfg.package ]
++ optional cfg.useInotify pkgs.syncthing-inotify;
```

You don't need to add it to systemPackages. It gets installed via the service.

```
wantedBy = [ "default.target" ];
```

This way syncthing is started by default for all users, which is probably not what you want. Without the wantedBy, the user would be responsible for linking it himself via `.config/systemd/user/default.target.wants` which is nicer.
