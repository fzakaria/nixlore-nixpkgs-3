From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolved: Include dbus alias of resolved unit
Date: Sat, 09 May 2020 17:13:34 +0000
Message-ID: <87263.c626207639@nixpkgs.nixlore.dev>
In-Reply-To: <87263@nixpkgs.nixlore.dev>
References: <87263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87263#issuecomment-626207639
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broke my build? Or it's missing an upstream component?

```
builder for '/nix/store/qz9dr0aq8sjblfzzq684yhkicsi3ry73-system-units.drv' failed with exit code 1; last 1 log lines:
  missing /nix/store/7s71p4xl1djjg4zi4skzx8nk5j2jw3hv-systemd-245.5/example/systemd/system/dbus-org.freedesktop.resolve1.service
cannot build derivation '/nix/store/6sm6gry8xvwgq2am3nisr040cigy3dgc-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sbzzxc92m08cw6ca2a3wixfhybgnarbf-nixos-system-terrenus-20.09.20200509.462c7fb.drv': 1 dependencies couldn't be built
```

I don't seem to have that file in my derivation at all
```
❯  tree result/ | rg dbus
│   │   │   ├── dbus-org.freedesktop.hostname1.service -> systemd-hostnamed.service
│   │   │   ├── dbus-org.freedesktop.import1.service -> systemd-importd.service
│   │   │   ├── dbus-org.freedesktop.locale1.service -> systemd-localed.service
│   │   │   ├── dbus-org.freedesktop.login1.service -> systemd-logind.service
│   │   │   ├── dbus-org.freedesktop.machine1.service -> systemd-machined.service
│   │   │   ├── dbus-org.freedesktop.timedate1.service -> systemd-timedated.service
    ├── dbus-1
```

Though I have 
```
❯  find result/ -name org.freedesktop.resolve1.service
result/share/dbus-1/system-services/org.freedesktop.resolve1.service
```
