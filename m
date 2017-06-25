From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mopidy-mpris: init at 1.3.1
Date: Sun, 25 Jun 2017 07:08:02 +0000
Message-ID: <26830.c310886787@nixpkgs.nixlore.dev>
In-Reply-To: <26830@nixpkgs.nixlore.dev>
References: <26830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26830#issuecomment-310886787
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will not with our mpris module (./nixos/modules/services/audio/mopidy.nix), right?

```
services.mopidy = {
  enable = true;
  extensionPackages = [ pkgs.mopidy-mpris ];
};
```

```
$ systemctl status mopidy
...
MPRIS frontend setup failed (org.freedesktop.DBus.Error.NotSupported: Unable to autolaunch a dbus-daemon without a $DISPLAY for X11)
...
```

This is probably ok, but it would be nice to add a short comment, how mopidy-mpris is supposed to be used.
