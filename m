From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission service: `mkdir -p` and `chmod` the download and incomplete dirs provided by users
Date: Sun, 08 Nov 2015 21:03:19 +0000
Message-ID: <10158.c154871683@nixpkgs.nixlore.dev>
In-Reply-To: <10158@nixpkgs.nixlore.dev>
References: <10158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10158#issuecomment-154871683
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@unaizalakain: A nice way to debug the unit is like this:

```
$ cd $NIXPKGS/nixos
$ grep ExecStartPre $(nix-build -A config.systemd.units.\"transmission.service\".unit)/*
these derivations will be built:
  /nix/store/iyfgfrrayb2hgyzdm5wj964hb3m9l6ig-unit-transmission.service.drv
building path(s) ‘/nix/store/wigjz0lbaax65b0yhqki6rrw6qk30555-unit-transmission.service’
ExecStartPre=/nix/store/disi5277lygfj6m7m3ajwvvp9mqdp4la-bash-4.3-p42/bin/bash -c "mkdir -p /var/lib/transmission /var/lib/transmission/.config/transmission-daemon /srv/torrents/ /srv/torrents/.incomplete/ && chmod 770 /var/lib/transmission %{settingsDir} /srv/torrents/ /srv/torrents/.incomplete/ && rm -f /var/lib/transmission/.config/transmission-daemon/settings.json && cp -f /nix/store/hdk094xlxzvbszxdx0hq9avql0laz8rd-settings.json /var/lib/transmission/.config/transmission-daemon/settings.json"
```

EDIT: specify that command must be run in NIXPKGS/nixos.
