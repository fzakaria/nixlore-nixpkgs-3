From: "Mayeu" <Mayeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syncthing systemd service wrongly generated
Date: Tue, 26 Jul 2016 08:01:26 +0000
Message-ID: <17229.c235191128@nixpkgs.nixlore.dev>
In-Reply-To: <17229@nixpkgs.nixlore.dev>
References: <17229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17229#issuecomment-235191128
X-GitHub-Login: Mayeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I am also experiencing this, syncthing does start when I boot my computer. But then I can not control it via `systemctl`.

Some info:
- NixOS 16.09pre87431.3badad8 (Flounder)
- nix-env (Nix) 1.11.2
- Nixpkgs 16.09pre87431.3badad8

The generated `syncthing.service` files looks like that (I am using syncthing013 for android compatibily, but the error was the same with the last version), and indeed lack a `ExecStop`, but the `ExecStart` is actually present:

```
[Unit]
After=network.target
Description=Syncthing service

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/m7iw35lmsbfi033jjrs2cfdrwfnpk7x7-glibc-locales-2.23/lib/locale/locale-archive"
Environment="PATH=/nix/store/038z6c3idjsy5a4gkqb70s1vml7ydylw-coreutils-8.25/bin:/nix/store/izh9gsfvi765hi89b0mwnfd58l4xgxd7-findutils-4.6.0/bin:/nix/store/8nm7vp5zw2lq3y2bvmq4yjnn2qgcm9rq-gnugrep-2.25/bin:/nix/store/r3m6xxf11rr65pyvfjslvj8lawpxjwi0-gnused-4.2.2/bin:/nix/store/qh030qmi0bqazrfjzgszagnpj45cwaaz-systemd-230/bin:/nix/store/038z6c3idjsy5a4gkqb70s1vml7ydylw-coreutils-8.25/sbin:/nix/store/izh9gsfvi765hi89b0mwnfd58l4xgxd7-findutils-4.6.0/sbin:/nix/store/8nm7vp5zw2lq3y2bvmq4yjnn2qgcm9rq-gnugrep-2.25/sbin:/nix/store/r3m6xxf11rr65pyvfjslvj8lawpxjwi0-gnused-4.2.2/sbin:/nix/store/qh030qmi0bqazrfjzgszagnpj45cwaaz-systemd-230/sbin"
Environment="STNORESTART=yes"
Environment="STNOUPGRADE=yes"
Environment="TZDIR=/nix/store/qykbpgnvs4vfl59663msq92rsbmgzwwa-tzdata-2016e/share/zoneinfo"

ExecStart=/nix/store/50qy104rdgg3s59m26h6y8dncps16zs4-syncthing-0.13.10/bin/syncthing -no-browser
Restart=on-failure
RestartForceExitStatus=3 4
SuccessExitStatus=2 3 4
```

`systemctl status syncthing`:

```
sudo systemctl status syncthing                                                                                                         ~
Failed to dump process list, ignoring: Unit syncthing.service is not loaded properly: Invalid argument.
● syncthing.service - Syncthing service
   Loaded: error (Reason: Invalid argument)
   Active: inactive (dead)

Jul 26 09:47:50 azathoth systemd[1]: syncthing.service: Service lacks both ExecStart= and ExecStop= setting. Refusing.
```

And has I was saying, it is actually running:

```
$ pgrep syncthing
3313
```

Hope that help.
