From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing service: support running from systemd --user instance
Date: Thu, 14 Apr 2016 14:11:15 +0000
Message-ID: <14683.c209962551@nixpkgs.nixlore.dev>
In-Reply-To: <14683@nixpkgs.nixlore.dev>
References: <14683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14683#issuecomment-209962551
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm , workflow as follows:
on a VM, I added to `/etc/nixos/configuration.nix`:

```
services.syncthing = {
  enable = true;
  systemService = false; # second time around I set this to true
};
```

Then:

```
git checkout -b st_systemd upstream/master
# hack, hack, hack
git commit -m "syncthing service: blablabla"
git checkout -b st_test channels/nixos-unstable
git cherry-pick my-previous-commit
nixos-rebuild switch -I nixpkgs=/home/peter/src/active/nixpkgs
systemctl --user start syncthing
```
