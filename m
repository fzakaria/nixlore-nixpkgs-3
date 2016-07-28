From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing service: add syncthing-inotify
Date: Thu, 28 Jul 2016 16:11:49 +0000
Message-ID: <17320.c235944186@nixpkgs.nixlore.dev>
In-Reply-To: <17320@nixpkgs.nixlore.dev>
References: <17320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17320#issuecomment-235944186
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jokogr there are basically 3 modes in which you will run syncthing and syncthing-inotify (and a lot of other software for that matter) under systemd but below I'm using just syncthing as an example (it's faster to type than syncthing-inotify):

1) system wide - single instance

Controlled by lib/systemd/system/syncthing.service where the service file has User=syncthing and Group=syncthing

2) system wide - multiple instances

Controlled by lib/systemd/system/syncthing@.service where the service file has User=%i and Group=%i

3) user mode - single instance

Controlled by lib/systemd/user/syncthing.service where the service file has no mention of User/Group as it will automatically run as the current user.

As you can see, there is no overlap between the files. There is similarly no overlap in the systemd service definitions in nix:

```
systemd = {
  services = {
    syncthing = {
      blablabla
    }
    "syncthing@" = {
      blablabla
    }
  };
  user.services = {
    syncthing = {
      blablabla
    };
  };
};
```

So those are the permutations that you need to cover. Hope that clarifies.
