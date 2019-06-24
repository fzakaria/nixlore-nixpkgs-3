From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: override systemd unit file execstart for bluetooth
Date: Mon, 24 Jun 2019 02:44:29 +0000
Message-ID: <63703.c504836857@nixpkgs.nixlore.dev>
In-Reply-To: <63703@nixpkgs.nixlore.dev>
References: <63703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63703#issuecomment-504836857
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We use systemd overrides for `serviceConfig`. If the service already has an `ExecStart` field, you need to clear it first, as per [`systemd.unit(5)`](https://www.freedesktop.org/software/systemd/man/systemd.unit.html#id-1.14.3).

In Nix, you can achieve that by using a list

```nix
  …
  systemd.user.services.bluetooth.serviceConfig.ExecStart = [
    ""
    "${pkgs.bluez}/libexec/bluetooth/bluetoothd --noplugin=avrcp"
  ];
  …
```

which will result in the expected `override.conf` file:

```desktop
…
ExecStart=
ExecStart=/nix/store/…/libexec/bluetooth/bluetoothd --noplugin=avrcp
…
```
